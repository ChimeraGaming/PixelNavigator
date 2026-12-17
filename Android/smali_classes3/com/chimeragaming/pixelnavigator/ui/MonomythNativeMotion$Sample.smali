.class final Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;
.super Ljava/lang/Object;
.source "MonomythNativeMotion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Sample"
.end annotation


# instance fields
.field final actors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;",
            ">;"
        }
    .end annotation
.end field

.field final capturedNanos:J

.field final group:I

.field final map:I

.field final playerKey:I


# direct methods
.method constructor <init>(IIILjava/util/Map;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;",
            ">;J)V"
        }
    .end annotation

    .line 149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;->group:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;->map:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;->playerKey:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;->actors:Ljava/util/Map;

    iput-wide p5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;->capturedNanos:J

    return-void
.end method
