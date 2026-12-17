.class public final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;
.super Ljava/lang/Object;
.source "GoldenSunBattleState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Unit"
.end annotation


# instance fields
.field public final agility:I

.field public final attack:I

.field public final defense:I

.field public final hp:I

.field public final id:I

.field public final level:I

.field public final luck:I

.field public final maxHP:I

.field public final maxPP:I

.field public final name:Ljava/lang/String;

.field public final power:[I

.field public final pp:I

.field public final resistance:[I

.field public final slot:I

.field public final status:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(IILjava/lang/String;IIIIIIIII[I[ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            "IIIIIIIII[I[I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->slot:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->id:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->name:Ljava/lang/String;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->level:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->hp:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->maxHP:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->pp:I

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->maxPP:I

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->attack:I

    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->defense:I

    iput p11, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->agility:I

    iput p12, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->luck:I

    iput-object p13, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->power:[I

    iput-object p14, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->resistance:[I

    invoke-static {p15}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->status:Ljava/util/List;

    return-void
.end method
