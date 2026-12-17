.class public final enum Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;
.super Ljava/lang/Enum;
.source "GameAssetPackManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Stage"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0007\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "PREPARING",
        "DOWNLOADING",
        "EXTRACTING",
        "VERIFYING",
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

.field private static final synthetic $VALUES:[Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

.field public static final enum DOWNLOADING:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

.field public static final enum EXTRACTING:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

.field public static final enum PREPARING:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

.field public static final enum VERIFYING:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;


# direct methods
.method private static final synthetic $values()[Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;
    .locals 4

    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->PREPARING:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->DOWNLOADING:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->EXTRACTING:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->VERIFYING:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    filled-new-array {v0, v1, v2, v3}, [Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 22
    new-instance v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    const-string v1, "PREPARING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->PREPARING:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    .line 23
    new-instance v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    const-string v1, "DOWNLOADING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->DOWNLOADING:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    .line 24
    new-instance v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    const-string v1, "EXTRACTING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->EXTRACTING:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    .line 25
    new-instance v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    const-string v1, "VERIFYING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->VERIFYING:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->$values()[Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->$VALUES:[Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->$VALUES:[Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->$ENTRIES:Lkotlin/enums/EnumEntries;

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
            "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 26
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;
    .locals 1
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 26
    check-cast v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    return-object v0
.end method

.method public static values()[Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;
    .locals 1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->$VALUES:[Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 26
    check-cast v0, [Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    return-object v0
.end method
