.class public final enum Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;
.super Ljava/lang/Enum;
.source "FireRedGameConfig.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\n\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\n\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "NONE",
        "STANDARD_ENCRYPTED",
        "EXPANSION_COMPRESSED",
        "EXPANSION_ENCRYPTED",
        "EXPANSION_ENCRYPTED_MAX_IVS",
        "ROGUE_ENCRYPTED",
        "WISHES_PREVIEW",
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

.field private static final synthetic $VALUES:[Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

.field public static final enum EXPANSION_COMPRESSED:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

.field public static final enum EXPANSION_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

.field public static final enum EXPANSION_ENCRYPTED_MAX_IVS:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

.field public static final enum NONE:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

.field public static final enum ROGUE_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

.field public static final enum STANDARD_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

.field public static final enum WISHES_PREVIEW:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;


# direct methods
.method private static final synthetic $values()[Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;
    .locals 7

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->NONE:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->STANDARD_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->EXPANSION_COMPRESSED:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->EXPANSION_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->EXPANSION_ENCRYPTED_MAX_IVS:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->ROGUE_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->WISHES_PREVIEW:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    filled-new-array/range {v0 .. v6}, [Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 63
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->NONE:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    .line 64
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    const-string v1, "STANDARD_ENCRYPTED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->STANDARD_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    .line 65
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    const-string v1, "EXPANSION_COMPRESSED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->EXPANSION_COMPRESSED:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    .line 66
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    const-string v1, "EXPANSION_ENCRYPTED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->EXPANSION_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    .line 67
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    const-string v1, "EXPANSION_ENCRYPTED_MAX_IVS"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->EXPANSION_ENCRYPTED_MAX_IVS:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    .line 68
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    const-string v1, "ROGUE_ENCRYPTED"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->ROGUE_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    .line 69
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    const-string v1, "WISHES_PREVIEW"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->WISHES_PREVIEW:Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->$values()[Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->$VALUES:[Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->$VALUES:[Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->$ENTRIES:Lkotlin/enums/EnumEntries;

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

    .line 62
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 70
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;
    .locals 1
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 70
    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    return-object v0
.end method

.method public static values()[Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;
    .locals 1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->$VALUES:[Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 70
    check-cast v0, [Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    return-object v0
.end method
