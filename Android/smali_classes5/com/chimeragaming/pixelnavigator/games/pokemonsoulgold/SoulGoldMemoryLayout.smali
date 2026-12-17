.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMemoryLayout;
.super Ljava/lang/Object;
.source "SoulGoldMemoryLayout.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0011\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMemoryLayout;",
        "",
        "<init>",
        "()V",
        "SAVE_BLOCK_POINTER",
        "",
        "MAP_HEADER",
        "SAVED_MAP_LAYOUT_ID_OFFSET",
        "OBJECT_EVENTS_MEMORY",
        "OBJECT_EVENT_COUNT",
        "",
        "OBJECT_EVENT_SIZE",
        "MAP_COORDINATE_OFFSET",
        "PLAYER_PARTY_COUNT_MEMORY",
        "PLAYER_PARTY_MEMORY",
        "PARTY_POKEMON_SIZE",
        "OBJECT_ATTRIBUTE_MEMORY",
        "OBJECT_VIDEO_MEMORY",
        "OBJECT_PALETTE_MEMORY",
        "SPRITES_MEMORY",
        "SPRITE_COUNT",
        "SPRITE_SIZE",
        "FLAGS_OFFSET",
        "FLAG_BYTES",
        "BATTLE_MONS_MEMORY",
        "BATTLE_MON_SIZE",
        "DEX_CAUGHT_OFFSET",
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
.field public static final BATTLE_MONS_MEMORY:J = 0x2001eccL

.field public static final BATTLE_MON_SIZE:I = 0x98

.field public static final DEX_CAUGHT_OFFSET:J = 0x3279L

.field public static final FLAGS_OFFSET:J = 0x1270L

.field public static final FLAG_BYTES:I = 0x2a9

.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMemoryLayout;

.field public static final MAP_COORDINATE_OFFSET:I = 0x7

.field public static final MAP_HEADER:J = 0x2003828L

.field public static final OBJECT_ATTRIBUTE_MEMORY:J = 0x7000000L

.field public static final OBJECT_EVENTS_MEMORY:J = 0x2003314L

.field public static final OBJECT_EVENT_COUNT:I = 0x10

.field public static final OBJECT_EVENT_SIZE:I = 0x24

.field public static final OBJECT_PALETTE_MEMORY:J = 0x5000200L

.field public static final OBJECT_VIDEO_MEMORY:J = 0x6010000L

.field public static final PARTY_POKEMON_SIZE:I = 0x60

.field public static final PLAYER_PARTY_COUNT_MEMORY:J = 0x2038dd5L

.field public static final PLAYER_PARTY_MEMORY:J = 0x203901cL

.field public static final SAVED_MAP_LAYOUT_ID_OFFSET:J = 0x32L

.field public static final SAVE_BLOCK_POINTER:J = 0x30040c4L

.field public static final SPRITES_MEMORY:J = 0x203bf38L

.field public static final SPRITE_COUNT:I = 0x80

.field public static final SPRITE_SIZE:I = 0x44


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMemoryLayout;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMemoryLayout;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMemoryLayout;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMemoryLayout;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
