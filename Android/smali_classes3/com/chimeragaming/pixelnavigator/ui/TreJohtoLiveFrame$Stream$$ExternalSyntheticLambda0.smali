.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Callback;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Callback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Callback;

    return-void
.end method


# virtual methods
.method public final onFrame(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;[ILandroid/graphics/Bitmap;J)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Callback;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->lambda$request$0(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Callback;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;[ILandroid/graphics/Bitmap;J)V

    return-void
.end method
