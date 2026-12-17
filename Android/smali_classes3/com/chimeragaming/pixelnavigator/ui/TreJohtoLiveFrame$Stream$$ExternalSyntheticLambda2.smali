.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;

.field public final synthetic f$1:J

.field public final synthetic f$2:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;

.field public final synthetic f$3:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;

.field public final synthetic f$4:[I

.field public final synthetic f$5:Landroid/graphics/Bitmap;

.field public final synthetic f$6:J


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;JLcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;[ILandroid/graphics/Bitmap;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;->f$0:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;

    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;->f$1:J

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;->f$2:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;->f$3:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;->f$4:[I

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;->f$5:Landroid/graphics/Bitmap;

    iput-wide p8, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;->f$6:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;->f$0:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;->f$1:J

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;->f$2:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;->f$3:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;->f$4:[I

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;->f$5:Landroid/graphics/Bitmap;

    iget-wide v7, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;->f$6:J

    invoke-virtual/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->lambda$requestDetailed$1$com-chimeragaming-pixelnavigator-ui-TreJohtoLiveFrame$Stream(JLcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;[ILandroid/graphics/Bitmap;J)V

    return-void
.end method
