.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda3;->f$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda3;->f$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->$r8$lambda$AWHJ5GevlGPLZ4ZRepfVhusIoVI(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;II)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method
