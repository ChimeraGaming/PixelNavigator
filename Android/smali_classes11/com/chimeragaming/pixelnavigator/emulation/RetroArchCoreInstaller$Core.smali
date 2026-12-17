.class public final enum Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
.super Ljava/lang/Enum;
.source "RetroArchCoreInstaller.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Core"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000c\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B!\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tj\u0002\u0008\u000cj\u0002\u0008\rj\u0002\u0008\u000e\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;",
        "",
        "id",
        "",
        "fileName",
        "displayName",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getId",
        "()Ljava/lang/String;",
        "getFileName",
        "getDisplayName",
        "MGBA",
        "GAMBATTE",
        "SWANSTATION",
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

.field private static final synthetic $VALUES:[Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

.field public static final enum GAMBATTE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

.field public static final enum PCEE2:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

.field public static final enum LRPS2:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

.field public static final enum MESEN:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

.field public static final enum MGBA:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

.field public static final enum SWANSTATION:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;


# instance fields
.field private final displayName:Ljava/lang/String;

.field private final fileName:Ljava/lang/String;

.field private final id:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .locals 6

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->MGBA:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->GAMBATTE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->SWANSTATION:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->LRPS2:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    sget-object v4, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->MESEN:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    sget-object v5, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->PCEE2:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    filled-new-array/range {v0 .. v5}, [Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 18
    new-instance v6, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    const-string v4, "mgba_libretro_android.so"

    const-string v5, "mGBA"

    const-string v1, "MGBA"

    const/4 v2, 0x0

    const-string v3, "mgba"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v6, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->MGBA:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    .line 19
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    const-string v11, "gambatte_libretro_android.so"

    const-string v12, "Gambatte"

    const-string v8, "GAMBATTE"

    const/4 v9, 0x1

    const-string v10, "gambatte"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->GAMBATTE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    .line 20
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    const-string v5, "swanstation_libretro_android.so"

    const-string v6, "SwanStation"

    const-string v2, "SWANSTATION"

    const/4 v3, 0x2

    const-string v4, "swanstation"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->SWANSTATION:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    const-string v5, "pcsx2_libretro_android.so"

    const-string v6, "LRPS2"

    const-string v2, "LRPS2"

    const/4 v3, 0x3

    const-string v4, "pcsx2"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->LRPS2:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    const-string v5, "mesen_libretro_android.so"

    const-string v6, "Mesen"

    const-string v2, "MESEN"

    const/4 v3, 0x4

    const-string v4, "mesen"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->MESEN:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    const-string v5, "pcee2_libretro_android.so"

    const-string v6, "PCEE2"

    const-string v2, "PCEE2"

    const/4 v3, 0x5

    const-string v4, "pcee2"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->PCEE2:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->$values()[Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->$VALUES:[Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->$VALUES:[Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .param p3, "id"    # Ljava/lang/String;
    .param p4, "fileName"    # Ljava/lang/String;
    .param p5, "displayName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->id:Ljava/lang/String;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->fileName:Ljava/lang/String;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->displayName:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 21
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .locals 1
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 21
    check-cast v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    return-object v0
.end method

.method public static values()[Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .locals 1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->$VALUES:[Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 21
    check-cast v0, [Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    return-object v0
.end method


# virtual methods
.method public final getDisplayName()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->displayName:Ljava/lang/String;

    return-object v0
.end method

.method public final getFileName()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->fileName:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->id:Ljava/lang/String;

    return-object v0
.end method
