.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;
.super Ljava/lang/Object;
.source "DragonWarsAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Event"
.end annotation


# instance fields
.field public final code:Ljava/lang/String;

.field public final color:I

.field public final detail:Ljava/lang/String;

.field public final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final source:I

.field public final title:Ljava/lang/String;

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->source:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->y:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->title:Ljava/lang/String;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->detail:Ljava/lang/String;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->code:Ljava/lang/String;

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->color:I

    invoke-static {p8}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->items:Ljava/util/List;

    return-void
.end method
