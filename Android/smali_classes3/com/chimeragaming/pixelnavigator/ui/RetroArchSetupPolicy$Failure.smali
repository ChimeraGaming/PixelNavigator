.class public final Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;
.super Ljava/lang/Object;
.source "RetroArchSetupPolicy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Failure"
.end annotation


# instance fields
.field public final attempt:Ljava/lang/String;

.field public final count:I

.field public final prompt:Z

.field public final promptedAt:I


# direct methods
.method private constructor <init>(IILjava/lang/String;Z)V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;->count:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;->promptedAt:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;->attempt:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;->prompt:Z

    .line 70
    return-void
.end method

.method synthetic constructor <init>(IILjava/lang/String;ZLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$1;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;-><init>(IILjava/lang/String;Z)V

    return-void
.end method
