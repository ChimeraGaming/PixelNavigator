.class final enum Lcom/chimeragaming/pixelnavigator/MainActivity$Page;
.super Ljava/lang/Enum;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Page"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chimeragaming/pixelnavigator/MainActivity$Page;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\u0008\u0082\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\nj\u0002\u0008\u000b\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/MainActivity$Page;",
        "",
        "title",
        "",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;)V",
        "getTitle",
        "()Ljava/lang/String;",
        "SYSTEMS",
        "ABOUT",
        "SETTINGS",
        "SECRETS",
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

.field private static final synthetic $VALUES:[Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

.field public static final enum ABOUT:Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

.field public static final enum SECRETS:Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

.field public static final enum SETTINGS:Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

.field public static final enum SYSTEMS:Lcom/chimeragaming/pixelnavigator/MainActivity$Page;


# instance fields
.field private final title:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/chimeragaming/pixelnavigator/MainActivity$Page;
    .locals 4

    sget-object v0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;->SYSTEMS:Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;->ABOUT:Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;->SETTINGS:Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;->SECRETS:Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    filled-new-array {v0, v1, v2, v3}, [Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 2928
    new-instance v0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    const/4 v1, 0x0

    const-string v2, "Systems"

    const-string v3, "SYSTEMS"

    invoke-direct {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;->SYSTEMS:Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    .line 2929
    new-instance v0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    const/4 v1, 0x1

    const-string v2, "About"

    const-string v3, "ABOUT"

    invoke-direct {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;->ABOUT:Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    .line 2930
    new-instance v0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    const/4 v1, 0x2

    const-string v2, "Settings"

    const-string v3, "SETTINGS"

    invoke-direct {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;->SETTINGS:Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    .line 2931
    new-instance v0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    const/4 v1, 0x3

    const-string v2, "Secrets"

    const-string v3, "SECRETS"

    invoke-direct {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;->SECRETS:Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;->$values()[Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;->$VALUES:[Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;->$VALUES:[Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .param p3, "title"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 2927
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;->title:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/chimeragaming/pixelnavigator/MainActivity$Page;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 2932
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/MainActivity$Page;
    .locals 1
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 2932
    check-cast v0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    return-object v0
.end method

.method public static values()[Lcom/chimeragaming/pixelnavigator/MainActivity$Page;
    .locals 1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;->$VALUES:[Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 2932
    check-cast v0, [Lcom/chimeragaming/pixelnavigator/MainActivity$Page;

    return-object v0
.end method


# virtual methods
.method public final getTitle()Ljava/lang/String;
    .locals 1

    .line 2927
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$Page;->title:Ljava/lang/String;

    return-object v0
.end method
