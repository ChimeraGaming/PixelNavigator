.class public final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;
.super Ljava/lang/Object;
.source "FusionEntities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Tank"
.end annotation


# instance fields
.field public final type:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(III)V
    .locals 0

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;->type:I

    return-void
.end method
