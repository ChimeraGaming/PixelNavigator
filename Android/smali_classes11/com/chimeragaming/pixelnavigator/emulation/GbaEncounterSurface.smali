.class public final enum Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
.super Ljava/lang/Enum;
.source "GbaEncounterSurfaceReader.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\n\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0019\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008j\u0002\u0008\nj\u0002\u0008\u000bj\u0002\u0008\u000c\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
        "",
        "jsonKey",
        "",
        "label",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V",
        "getJsonKey",
        "()Ljava/lang/String;",
        "getLabel",
        "LAND",
        "WATER",
        "FISHING",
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

.field private static final synthetic $VALUES:[Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

.field public static final enum FISHING:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

.field public static final enum LAND:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

.field public static final enum WATER:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;


# instance fields
.field private final jsonKey:Ljava/lang/String;

.field private final label:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .locals 3

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->LAND:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->WATER:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->FISHING:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    filled-new-array {v0, v1, v2}, [Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 4
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    const-string v1, "land"

    const-string v2, "Land encounters"

    const-string v3, "LAND"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->LAND:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    .line 5
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    const-string v1, "water"

    const-string v2, "Surf encounters"

    const-string v3, "WATER"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->WATER:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    .line 6
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    const-string v1, "fishing"

    const-string v2, "Fishing encounters"

    const-string v3, "FISHING"

    const/4 v4, 0x2

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->FISHING:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->$values()[Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->$VALUES:[Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->$VALUES:[Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .param p3, "jsonKey"    # Ljava/lang/String;
    .param p4, "label"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->jsonKey:Ljava/lang/String;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->label:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 7
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .locals 1
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 7
    check-cast v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    return-object v0
.end method

.method public static values()[Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .locals 1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->$VALUES:[Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 7
    check-cast v0, [Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    return-object v0
.end method


# virtual methods
.method public final getJsonKey()Ljava/lang/String;
    .locals 1

    .line 3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->jsonKey:Ljava/lang/String;

    return-object v0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 1

    .line 3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->label:Ljava/lang/String;

    return-object v0
.end method
