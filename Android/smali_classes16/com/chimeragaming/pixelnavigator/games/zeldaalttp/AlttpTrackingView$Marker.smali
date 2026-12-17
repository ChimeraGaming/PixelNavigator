.class final Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;
.super Ljava/lang/Object;
.source "AlttpTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Marker"
.end annotation


# instance fields
.field final category:Ljava/lang/String;

.field final floor:I

.field final hp:I

.field final itemId:I

.field final name:Ljava/lang/String;

.field final size:I

.field final status:Ljava/lang/String;

.field final type:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 11

    .line 341
    const/4 v9, -0x1

    const/16 v10, 0x10

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    invoke-direct/range {v0 .. v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    return-void
.end method

.method constructor <init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V
    .locals 0

    .line 342
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->type:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->hp:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->status:Ljava/lang/String;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->name:Ljava/lang/String;

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->category:Ljava/lang/String;

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->floor:I

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->itemId:I

    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->size:I

    return-void
.end method
