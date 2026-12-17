.class public interface abstract Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;
.super Ljava/lang/Object;
.source "HudTelemetry.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource$DefaultImpls;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008f\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H&J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0008\u0010\u0008\u001a\u00020\u0005H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;",
        "",
        "hudTelemetry",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;",
        "setHudEmbedded",
        "",
        "enabled",
        "",
        "onCompanionSettingsChanged",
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


# virtual methods
.method public abstract hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
.end method

.method public abstract onCompanionSettingsChanged()V
.end method

.method public abstract setHudEmbedded(Z)V
.end method
