.class final enum Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;
.super Ljava/lang/Enum;
.source "RetroArchSetupConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "MemoryReply"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

.field public static final enum BYTE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

.field public static final enum INVALID:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

.field public static final enum NONE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

.field public static final enum NO_CORE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;


# direct methods
.method private static synthetic $values()[Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;
    .locals 4

    .line 114
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->NONE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->NO_CORE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->BYTE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->INVALID:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    filled-new-array {v0, v1, v2, v3}, [Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 114
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->NONE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    const-string v1, "NO_CORE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->NO_CORE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    const-string v1, "BYTE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->BYTE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    const-string v1, "INVALID"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->INVALID:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->$values()[Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->$VALUES:[Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 114
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;
    .locals 1

    .line 114
    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    return-object p0
.end method

.method public static values()[Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;
    .locals 1

    .line 114
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->$VALUES:[Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    invoke-virtual {v0}, [Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    return-object v0
.end method
