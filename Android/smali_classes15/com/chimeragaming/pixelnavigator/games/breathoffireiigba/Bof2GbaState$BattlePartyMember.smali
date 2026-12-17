.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattlePartyMember;
.super Ljava/lang/Object;
.source "Bof2GbaState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BattlePartyMember"
.end annotation


# instance fields
.field public final level:I

.field public final name:Ljava/lang/String;

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(Ljava/lang/String;IFF)V
    .locals 0

    .line 339
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 340
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattlePartyMember;->name:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattlePartyMember;->level:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattlePartyMember;->x:F

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattlePartyMember;->y:F

    .line 341
    return-void
.end method
