.class public final Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$PartyContext;
.super Ljava/lang/Object;
.source "MonomythRamData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PartyContext"
.end annotation


# instance fields
.field public final gender:I

.field public final palettes:Z

.field public final publicId:I

.field public final trainer:Ljava/lang/String;


# direct methods
.method constructor <init>(ZLjava/lang/String;II)V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$PartyContext;->palettes:Z

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$PartyContext;->trainer:Ljava/lang/String;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$PartyContext;->publicId:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$PartyContext;->gender:I

    return-void
.end method
