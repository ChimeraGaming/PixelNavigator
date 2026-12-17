.class final enum Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;
.super Ljava/lang/Enum;
.source "RetroArchSetupFlow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "ProviderCheck"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

.field public static final enum ALLOWED:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

.field public static final enum MISSING_AUTHORITY:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

.field public static final enum OTHER_PROFILE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

.field public static final enum WRONG_OWNER:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

.field public static final enum WRONG_PROVIDER:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;


# direct methods
.method private static synthetic $values()[Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;
    .locals 5

    .line 361
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->ALLOWED:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->MISSING_AUTHORITY:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->OTHER_PROFILE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->WRONG_OWNER:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->WRONG_PROVIDER:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 361
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    const-string v1, "ALLOWED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->ALLOWED:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    const-string v1, "MISSING_AUTHORITY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->MISSING_AUTHORITY:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    const-string v1, "OTHER_PROFILE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->OTHER_PROFILE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    const-string v1, "WRONG_OWNER"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->WRONG_OWNER:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    const-string v1, "WRONG_PROVIDER"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->WRONG_PROVIDER:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->$values()[Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->$VALUES:[Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 361
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;
    .locals 1

    .line 361
    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    return-object p0
.end method

.method public static values()[Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;
    .locals 1

    .line 361
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->$VALUES:[Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    invoke-virtual {v0}, [Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    return-object v0
.end method
