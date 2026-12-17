.class synthetic Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$2;
.super Ljava/lang/Object;
.source "RetroArchSetupFlow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$chimeragaming$pixelnavigator$ui$RetroArchSetupFlow$ProviderCheck:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 385
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->values()[Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$2;->$SwitchMap$com$chimeragaming$pixelnavigator$ui$RetroArchSetupFlow$ProviderCheck:[I

    :try_start_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$2;->$SwitchMap$com$chimeragaming$pixelnavigator$ui$RetroArchSetupFlow$ProviderCheck:[I

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->MISSING_AUTHORITY:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    :try_start_1
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$2;->$SwitchMap$com$chimeragaming$pixelnavigator$ui$RetroArchSetupFlow$ProviderCheck:[I

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->OTHER_PROFILE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    :goto_1
    :try_start_2
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$2;->$SwitchMap$com$chimeragaming$pixelnavigator$ui$RetroArchSetupFlow$ProviderCheck:[I

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->WRONG_OWNER:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    :goto_2
    :try_start_3
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$2;->$SwitchMap$com$chimeragaming$pixelnavigator$ui$RetroArchSetupFlow$ProviderCheck:[I

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->WRONG_PROVIDER:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception v0

    :goto_3
    return-void
.end method
