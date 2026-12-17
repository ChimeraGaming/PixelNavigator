.class public final enum Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;
.super Ljava/lang/Enum;
.source "Gen3PartyReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Format"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0008\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "STANDARD_ENCRYPTED",
        "CLOVER_ENCRYPTED",
        "EXPANSION_COMPRESSED",
        "EXPANSION_ENCRYPTED",
        "ROGUE_ENCRYPTED",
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


# static fields
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

.field public static final enum CLOVER_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

.field public static final enum EXPANSION_COMPRESSED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

.field public static final enum EXPANSION_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

.field public static final enum ROGUE_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

.field public static final enum STANDARD_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;


# direct methods
.method private static final synthetic $values()[Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;
    .locals 5

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->STANDARD_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->CLOVER_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->EXPANSION_COMPRESSED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->EXPANSION_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->ROGUE_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 16
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    const-string v1, "STANDARD_ENCRYPTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->STANDARD_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    .line 17
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    const-string v1, "CLOVER_ENCRYPTED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->CLOVER_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    .line 18
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    const-string v1, "EXPANSION_COMPRESSED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->EXPANSION_COMPRESSED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    .line 20
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    const-string v1, "EXPANSION_ENCRYPTED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->EXPANSION_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    .line 22
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    const-string v1, "ROGUE_ENCRYPTED"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->ROGUE_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->$values()[Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->$VALUES:[Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->$VALUES:[Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 15
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 23
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;
    .locals 1
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 23
    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    return-object v0
.end method

.method public static values()[Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;
    .locals 1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->$VALUES:[Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 23
    check-cast v0, [Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    return-object v0
.end method
