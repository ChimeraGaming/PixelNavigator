.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field public final synthetic f$2:J

.field public final synthetic f$3:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JLcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda1;->f$0:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda1;->f$1:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda1;->f$2:J

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda1;->f$3:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda1;->f$0:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda1;->f$1:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda1;->f$2:J

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda1;->f$3:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->lambda$requestDetailed$2$com-chimeragaming-pixelnavigator-ui-TreJohtoLiveFrame$Stream(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JLcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;)V

    return-void
.end method
