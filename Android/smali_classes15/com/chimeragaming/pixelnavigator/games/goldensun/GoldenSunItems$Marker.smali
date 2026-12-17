.class public final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;
.super Ljava/lang/Object;
.source "GoldenSunItems.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Marker"
.end annotation


# instance fields
.field public final chest:Z

.field public final claimed:Z

.field public final coins:Z

.field public final flag:I

.field public final hidden:Z

.field public final id:I

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(FFIZIZZZ)V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->x:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->y:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->id:I

    iput-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->coins:Z

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->flag:I

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->hidden:Z

    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->claimed:Z

    iput-boolean p8, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->chest:Z

    return-void
.end method
