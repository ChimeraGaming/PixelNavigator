.class final Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Info;
.super Ljava/lang/Object;
.source "MonomythRamData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Info"
.end annotation


# instance fields
.field final description:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final pocket:I


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Info;->name:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Info;->pocket:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Info;->description:Ljava/lang/String;

    return-void
.end method
