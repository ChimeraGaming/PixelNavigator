.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;
.super Ljava/lang/Object;
.source "DragonQuestVScene.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Mesh"
.end annotation


# instance fields
.field private final curves:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;

.field public final name:Ljava/lang/String;

.field public final parts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/List;[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;",
            ">;[",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;",
            ")V"
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->parts:Ljava/util/List;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->curves:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;

    .line 23
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;)[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->curves:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;

    return-object p0
.end method


# virtual methods
.method public pose(J)[F
    .locals 4

    .line 25
    const/16 v0, 0xa

    new-array v1, v0, [F

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->curves:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;

    aget-object v3, v3, v2

    invoke-virtual {v3, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->fixedAt(J)F

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method
