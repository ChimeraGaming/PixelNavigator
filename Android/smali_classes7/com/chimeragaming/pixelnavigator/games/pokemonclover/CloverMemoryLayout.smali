.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMemoryLayout;
.super Ljava/lang/Object;
.source "CloverMemoryLayout.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u000c\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0008X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0008X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0008X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0008X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0008X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMemoryLayout;",
        "",
        "<init>",
        "()V",
        "SAVE_BLOCK_POINTER",
        "",
        "MAP_HEADER",
        "POSITION_BYTE_COUNT",
        "",
        "OBJECT_ATTRIBUTE_MEMORY",
        "OBJECT_VIDEO_MEMORY",
        "OBJECT_PALETTE_MEMORY",
        "OBJECT_EVENTS_MEMORY",
        "OBJECT_EVENT_COUNT",
        "OBJECT_EVENT_SIZE",
        "MAP_COORDINATE_OFFSET",
        "PLAYER_PARTY_COUNT",
        "PLAYER_PARTY",
        "PARTY_POKEMON_SIZE",
        "BOX_POKEMON_SIZE",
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
.field public static final BOX_POKEMON_SIZE:I = 0x50

.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMemoryLayout;

.field public static final MAP_COORDINATE_OFFSET:I = 0x7

.field public static final MAP_HEADER:J = 0x2036dfcL

.field public static final OBJECT_ATTRIBUTE_MEMORY:J = 0x7000000L

.field public static final OBJECT_EVENTS_MEMORY:J = 0x2036e38L

.field public static final OBJECT_EVENT_COUNT:I = 0x10

.field public static final OBJECT_EVENT_SIZE:I = 0x24

.field public static final OBJECT_PALETTE_MEMORY:J = 0x5000200L

.field public static final OBJECT_VIDEO_MEMORY:J = 0x6010000L

.field public static final PARTY_POKEMON_SIZE:I = 0x64

.field public static final PLAYER_PARTY:J = 0x2024284L

.field public static final PLAYER_PARTY_COUNT:J = 0x2024029L

.field public static final POSITION_BYTE_COUNT:I = 0x8

.field public static final SAVE_BLOCK_POINTER:J = 0x3005008L


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMemoryLayout;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMemoryLayout;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMemoryLayout;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMemoryLayout;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
