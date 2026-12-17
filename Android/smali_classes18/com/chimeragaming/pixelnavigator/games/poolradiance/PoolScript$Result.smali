.class public final Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;
.super Ljava/lang/Object;
.source "PoolScript.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public final kind:Ljava/lang/String;

.field public final options:[Ljava/lang/String;

.field public final random:Z

.field public final source:I

.field public final text:Ljava/lang/String;

.field public final values:[I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;I[I[Ljava/lang/String;Z)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->kind:Ljava/lang/String;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->text:Ljava/lang/String;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->source:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->values:[I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->options:[Ljava/lang/String;

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->random:Z

    return-void
.end method
