.class final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;
.super Ljava/lang/Object;
.source "TreJohtoMenuLauncher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Snapshot"
.end annotation


# instance fields
.field final callback2:J

.field final menuHash:I

.field final pocketTitleHash:I

.field final scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

.field final start:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;I)V
    .locals 7

    .line 34
    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;IIJ)V

    .line 35
    return-void
.end method

.method constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;IIJ)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    .line 40
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->start:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    .line 41
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->menuHash:I

    .line 42
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->pocketTitleHash:I

    .line 43
    iput-wide p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->callback2:J

    .line 44
    return-void
.end method
