.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$atlases$1;
.super Landroid/util/LruCache;
.source "EmeraldRogueRuntimeMapReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;-><init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/LruCache<",
        "Ljava/lang/String;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001\u00a8\u0006\u0004"
    }
    d2 = {
        "com/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$atlases$1",
        "Landroid/util/LruCache;",
        "",
        "Landroid/graphics/Bitmap;",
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


# direct methods
.method constructor <init>()V
    .locals 1

    .line 51
    const/16 v0, 0x8

    invoke-direct {p0, v0}, Landroid/util/LruCache;-><init>(I)V

    return-void
.end method
