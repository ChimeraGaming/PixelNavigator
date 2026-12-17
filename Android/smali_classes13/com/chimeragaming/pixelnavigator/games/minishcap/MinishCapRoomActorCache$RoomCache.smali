.class final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;
.super Ljava/lang/Object;
.source "MinishCapRoomActorCache.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RoomCache"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R-\u0010\u0004\u001a\u001e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005j\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0007`\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR-\u0010\u000b\u001a\u001e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u0005j\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r`\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\n\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;",
        "",
        "<init>",
        "()V",
        "actors",
        "Ljava/util/LinkedHashMap;",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$StableKey;",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$LearnedActor;",
        "Lkotlin/collections/LinkedHashMap;",
        "getActors",
        "()Ljava/util/LinkedHashMap;",
        "appearances",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
        "getAppearances",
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


# instance fields
.field private final actors:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$StableKey;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$LearnedActor;",
            ">;"
        }
    .end annotation
.end field

.field private final appearances:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;->actors:Ljava/util/LinkedHashMap;

    .line 59
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;->appearances:Ljava/util/LinkedHashMap;

    .line 56
    return-void
.end method


# virtual methods
.method public final getActors()Ljava/util/LinkedHashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/LinkedHashMap<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$StableKey;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$LearnedActor;",
            ">;"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;->actors:Ljava/util/LinkedHashMap;

    return-object v0
.end method

.method public final getAppearances()Ljava/util/LinkedHashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/LinkedHashMap<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;"
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;->appearances:Ljava/util/LinkedHashMap;

    return-object v0
.end method
