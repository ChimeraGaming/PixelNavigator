.class public final Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;
.super Ljava/lang/Object;
.source "AlttpState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Actor"
.end annotation


# instance fields
.field public final hp:I

.field public final slot:I

.field public final state:I

.field public final type:I

.field public final x:I

.field public final y:I


# direct methods
.method public constructor <init>(IIIIII)V
    .locals 0

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->slot:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->type:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->x:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->y:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->hp:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->state:I

    .line 129
    return-void
.end method
