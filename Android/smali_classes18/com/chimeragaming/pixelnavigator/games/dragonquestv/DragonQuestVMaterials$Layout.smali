.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;
.super Ljava/lang/Object;
.source "DragonQuestVMaterials.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Layout"
.end annotation


# instance fields
.field first:I

.field groupId:I

.field groupSource:I

.field owner:I

.field final surfaces:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;",
            ">;"
        }
    .end annotation
.end field

.field uvCount:I

.field uvPointer:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->surfaces:Ljava/util/List;

    return-void
.end method
