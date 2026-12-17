.class public final Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;
.super Ljava/lang/Object;
.source "BardsTaleInformation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Info"
.end annotation


# instance fields
.field public final code:Ljava/lang/String;

.field public final level:I

.field public final name:Ljava/lang/String;

.field public final text:Ljava/lang/String;

.field public final type:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->level:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->type:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->name:Ljava/lang/String;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->code:Ljava/lang/String;

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->text:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z
    .locals 3

    .line 8
    if-eqz p1, :cond_0

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->level:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->level:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->x:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->y:I

    const/4 v2, 0x4

    invoke-virtual {p1, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->cell(III)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
