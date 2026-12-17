.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;
.super Ljava/lang/Object;
.source "Bof2GbaState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Battle"
.end annotation


# instance fields
.field public final actors:[I

.field public final arena:[I

.field public final enemies:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;",
            ">;"
        }
    .end annotation
.end field

.field public final party:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattlePartyMember;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>([I[ILjava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I[I",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattlePartyMember;",
            ">;)V"
        }
    .end annotation

    .line 331
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 332
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->arena:[I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->actors:[I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->enemies:Ljava/util/List;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->party:Ljava/util/List;

    .line 333
    return-void
.end method
