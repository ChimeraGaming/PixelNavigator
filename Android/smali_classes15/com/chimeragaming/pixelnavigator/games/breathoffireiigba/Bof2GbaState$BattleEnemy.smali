.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;
.super Ljava/lang/Object;
.source "Bof2GbaState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BattleEnemy"
.end annotation


# instance fields
.field public final agility:I

.field public final defense:I

.field public final dropChance:Ljava/lang/String;

.field public final experience:I

.field public final hp:I

.field public final maxHp:I

.field public final name:Ljava/lang/String;

.field public final normalDrop:Ljava/lang/String;

.field public final power:I

.field public final rareDrop:Ljava/lang/String;

.field public final slot:I

.field public final zenny:I


# direct methods
.method constructor <init>(ILjava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 348
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 349
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->slot:I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->name:Ljava/lang/String;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->hp:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->maxHp:I

    .line 350
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->power:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->defense:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->agility:I

    .line 351
    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->experience:I

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->zenny:I

    .line 352
    iput-object p10, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->normalDrop:Ljava/lang/String;

    iput-object p11, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->rareDrop:Ljava/lang/String;

    iput-object p12, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->dropChance:Ljava/lang/String;

    .line 353
    return-void
.end method
