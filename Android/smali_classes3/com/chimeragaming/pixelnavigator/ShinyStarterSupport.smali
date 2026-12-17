.class public final enum Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
.super Ljava/lang/Enum;
.source "GameProfile.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\n\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0013\u0008\u0002\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\nj\u0002\u0008\u000bj\u0002\u0008\u000c\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;",
        "",
        "settingLabel",
        "",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;)V",
        "getSettingLabel",
        "()Ljava/lang/String;",
        "NOT_APPLICABLE",
        "NOT_IMPLEMENTED",
        "SHINY_ONLY",
        "MAX_IVS",
        "MAX_EVS",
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

.field private static final synthetic $VALUES:[Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

.field public static final enum MAX_EVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

.field public static final enum MAX_IVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

.field public static final enum NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

.field public static final enum NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

.field public static final enum SHINY_ONLY:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;


# instance fields
.field private final settingLabel:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    .locals 5

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->SHINY_ONLY:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_IVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    sget-object v4, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_EVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 27
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    const-string v1, "NOT_APPLICABLE"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 30
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    const-string v1, "NOT_IMPLEMENTED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 33
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    const/4 v1, 0x2

    const-string v2, "Shiny starter"

    const-string v3, "SHINY_ONLY"

    invoke-direct {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->SHINY_ONLY:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 36
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    const/4 v1, 0x3

    const-string v2, "Shiny starter + max IVs"

    const-string v3, "MAX_IVS"

    invoke-direct {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_IVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 39
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    const/4 v1, 0x4

    const-string v2, "Shiny starter + max EVs"

    const-string v3, "MAX_EVS"

    invoke-direct {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_EVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->$values()[Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->$VALUES:[Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->$VALUES:[Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .param p3, "settingLabel"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->settingLabel:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 40
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    .locals 1
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 40
    check-cast v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    return-object v0
.end method

.method public static values()[Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    .locals 1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->$VALUES:[Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 40
    check-cast v0, [Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    return-object v0
.end method


# virtual methods
.method public final getSettingLabel()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->settingLabel:Ljava/lang/String;

    return-object v0
.end method
