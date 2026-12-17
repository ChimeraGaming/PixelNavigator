.class public final enum Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
.super Ljava/lang/Enum;
.source "GbaOverworldSceneReader.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0007\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "CHARACTER",
        "FIELD_PROP",
        "PICKUP",
        "QUEST",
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

.field private static final synthetic $VALUES:[Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

.field public static final enum CHARACTER:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

.field public static final enum FIELD_PROP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

.field public static final enum PICKUP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

.field public static final enum QUEST:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;


# direct methods
.method private static final synthetic $values()[Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
    .locals 4

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->CHARACTER:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->FIELD_PROP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->PICKUP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->QUEST:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    filled-new-array {v0, v1, v2, v3}, [Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 21
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    const-string v1, "CHARACTER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->CHARACTER:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    const-string v1, "FIELD_PROP"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->FIELD_PROP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    const-string v1, "PICKUP"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->PICKUP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    const-string v1, "QUEST"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->QUEST:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->$values()[Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->$VALUES:[Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->$VALUES:[Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->$ENTRIES:Lkotlin/enums/EnumEntries;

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

    .line 21
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 21
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
    .locals 1
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 21
    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    return-object v0
.end method

.method public static values()[Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
    .locals 1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->$VALUES:[Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 21
    check-cast v0, [Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    return-object v0
.end method
