.class public final enum Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;
.super Ljava/lang/Enum;
.source "RetroArchMemoryClient.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0007\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0014\u0010\u0002\u001a\u00020\u0003X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007j\u0002\u0008\u0008j\u0002\u0008\t\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;",
        "",
        "readCommand",
        "",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;)V",
        "getReadCommand$app_debug",
        "()Ljava/lang/String;",
        "SYSTEM_MEMORY",
        "ACHIEVEMENT_RAM",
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

.field private static final synthetic $VALUES:[Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

.field public static final enum ACHIEVEMENT_RAM:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

.field public static final enum SYSTEM_MEMORY:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;


# instance fields
.field private final readCommand:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;
    .locals 2

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->SYSTEM_MEMORY:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->ACHIEVEMENT_RAM:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    filled-new-array {v0, v1}, [Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 10
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    const/4 v1, 0x0

    const-string v2, "READ_CORE_MEMORY"

    const-string v3, "SYSTEM_MEMORY"

    invoke-direct {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->SYSTEM_MEMORY:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    .line 11
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    const/4 v1, 0x1

    const-string v2, "READ_CORE_RAM"

    const-string v3, "ACHIEVEMENT_RAM"

    invoke-direct {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->ACHIEVEMENT_RAM:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->$values()[Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->$VALUES:[Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->$VALUES:[Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .param p3, "readCommand"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 9
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->readCommand:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 12
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;
    .locals 1
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 12
    check-cast v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    return-object v0
.end method

.method public static values()[Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;
    .locals 1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->$VALUES:[Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 12
    check-cast v0, [Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    return-object v0
.end method


# virtual methods
.method public final getReadCommand$app_debug()Ljava/lang/String;
    .locals 1

    .line 9
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->readCommand:Ljava/lang/String;

    return-object v0
.end method
