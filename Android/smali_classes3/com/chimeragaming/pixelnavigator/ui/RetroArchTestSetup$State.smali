.class final Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;
.super Ljava/lang/Object;
.source "RetroArchTestSetup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field busy:Z

.field lastStep:Ljava/lang/String;

.field mode:Ljava/lang/String;

.field profile:Ljava/lang/String;

.field reporting:Z

.field target:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->lastStep:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->target:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->profile:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->mode:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$1;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;-><init>()V

    return-void
.end method
