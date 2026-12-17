.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader$Companion;
.super Ljava/lang/Object;
.source "BreathOfFireIIIBattleReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0016\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0014\u0010\u0004\u001a\u00020\u0005X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0014\u0010\u0008\u001a\u00020\u0005X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0007R\u000e\u0010\n\u001a\u00020\u000bX\u0080T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u000bX\u0080T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000bX\u0082T\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader$Companion;",
        "",
        "<init>",
        "()V",
        "ENEMY_SLOT_ADDRESSES",
        "",
        "getENEMY_SLOT_ADDRESSES$app_debug",
        "()[J",
        "PARTY_SLOT_ADDRESSES",
        "getPARTY_SLOT_ADDRESSES$app_debug",
        "ENEMY_RECORD_SIZE",
        "",
        "PARTY_RECORD_SIZE",
        "MAX_STAT",
        "PLAYABLE_NAMES",
        "",
        "",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getENEMY_SLOT_ADDRESSES$app_debug()[J
    .locals 1

    .line 107
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->access$getENEMY_SLOT_ADDRESSES$cp()[J

    move-result-object v0

    return-object v0
.end method

.method public final getPARTY_SLOT_ADDRESSES$app_debug()[J
    .locals 1

    .line 113
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->access$getPARTY_SLOT_ADDRESSES$cp()[J

    move-result-object v0

    return-object v0
.end method
