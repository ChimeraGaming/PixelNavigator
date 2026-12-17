.class public final Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;
.super Ljava/lang/Object;
.source "ReleaseBuildPolicy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Build"
.end annotation


# instance fields
.field public final versionCode:J

.field public final versionName:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;J)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;->versionName:Ljava/lang/String;

    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;->versionCode:J

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;JLcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$1;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;-><init>(Ljava/lang/String;J)V

    return-void
.end method
