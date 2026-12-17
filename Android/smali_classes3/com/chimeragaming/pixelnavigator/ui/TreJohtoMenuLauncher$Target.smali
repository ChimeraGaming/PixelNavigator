.class public final enum Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;
.super Ljava/lang/Enum;
.source "TreJohtoMenuLauncher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Target"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

.field public static final enum BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

.field public static final enum PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;


# direct methods
.method private static synthetic $values()[Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;
    .locals 2

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    filled-new-array {v0, v1}, [Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 9
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    const-string v1, "BAG"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    const-string v1, "PARTY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->$values()[Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->$VALUES:[Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 9
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;
    .locals 1

    .line 9
    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    return-object p0
.end method

.method public static values()[Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;
    .locals 1

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->$VALUES:[Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    invoke-virtual {v0}, [Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    return-object v0
.end method
