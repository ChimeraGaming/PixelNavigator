.class public final Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;
.super Ljava/lang/Object;
.source "PoolRadianceAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Event"
.end annotation


# instance fields
.field final cells:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final code:Ljava/lang/String;

.field public final color:I

.field public final detail:Ljava/lang/String;

.field public final faceMask:I

.field public final method:I

.field public final region:I

.field public final source:I

.field public final title:Ljava/lang/String;

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIII",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->region:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->method:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->source:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->faceMask:I

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->title:Ljava/lang/String;

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->detail:Ljava/lang/String;

    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->code:Ljava/lang/String;

    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->color:I

    iput-object p11, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->cells:Ljava/util/Set;

    return-void
.end method
