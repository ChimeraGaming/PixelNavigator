.class public final Lcom/chimeragaming/pixelnavigator/GameRegistry;
.super Ljava/lang/Object;
.source "GameRegistry.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGameRegistry.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GameRegistry.kt\ncom/chimeragaming/pixelnavigator/GameRegistry\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,464:1\n774#2:465\n865#2,2:466\n774#2:468\n865#2,2:469\n295#2,2:471\n*S KotlinDebug\n*F\n+ 1 GameRegistry.kt\ncom/chimeragaming/pixelnavigator/GameRegistry\n*L\n402#1:465\n402#1:466,2\n404#1:468\n404#1:469,2\n405#1:471,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0014\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u00052\u0006\u0010\n\u001a\u00020\u000bJ\u001c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u00052\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u000bJ\u0012\u0010\r\u001a\u0004\u0018\u00010\u00062\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000bJ2\u0010\u000f\u001a\u00020\u00062\u0006\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\u000b2\u0006\u0010\u0011\u001a\u00020\u000b2\u0006\u0010\u0012\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\n\u001a\u00020\u000bH\u0002J<\u0010\u0013\u001a\u00020\u00062\u0006\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\u000b2\u0006\u0010\u0011\u001a\u00020\u000b2\u0006\u0010\u0012\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u0015H\u0002J\u0018\u0010\u0016\u001a\u00020\u00062\u0006\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\u000bH\u0002J \u0010\u0017\u001a\u00020\u00062\u0006\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u000bH\u0002R\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/GameRegistry;",
        "",
        "<init>",
        "()V",
        "games",
        "",
        "Lcom/chimeragaming/pixelnavigator/GameProfile;",
        "getGames",
        "()Ljava/util/List;",
        "forSystem",
        "systemId",
        "",
        "categoryId",
        "find",
        "id",
        "pokemonLaunchOnly",
        "displayName",
        "version",
        "romFileName",
        "pokemonLive",
        "artworkRes",
        "",
        "pokemonComingSoon",
        "nonPokemonPlaceholder",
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
.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;

.field private static final games:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/GameProfile;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 32

    new-instance v0, Lcom/chimeragaming/pixelnavigator/GameRegistry;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/GameRegistry;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;

    .line 4
    nop

    .line 5
    const/16 v0, 0x4f

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/GameProfile;

    new-instance v16, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 6
    nop

    .line 7
    nop

    .line 8
    nop

    .line 9
    nop

    .line 10
    sget v6, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_clover:I

    .line 11
    nop

    .line 12
    sget-object v8, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 5
    nop

    .line 13
    sget-object v11, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_EVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 5
    const/16 v14, 0xd80

    const/4 v15, 0x0

    const-string v2, "pokemon_clover"

    const-string v3, "game_boy_advance"

    const-string v4, "Pok\u00e9mon Clover"

    const-string v5, "v1.3.3"

    const-string v7, "/storage/emulated/0/ROMs/gba/Clover v1.3.3.gba"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v1, v16

    invoke-direct/range {v1 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v1, 0x0

    aput-object v16, v0, v1

    .line 15
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 16
    nop

    .line 17
    nop

    .line 18
    nop

    .line 19
    nop

    .line 20
    sget v22, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_crown:I

    .line 21
    nop

    .line 22
    sget-object v24, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 15
    nop

    .line 23
    sget-object v26, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->EXPOSED_NOT_MAPPED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;

    .line 24
    sget-object v27, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 25
    nop

    .line 15
    const/16 v30, 0x880

    const/16 v31, 0x0

    const-string v18, "pokemon_crown"

    const-string v19, "game_boy_advance"

    const-string v20, "Pok\u00e9mon Crown"

    const-string v21, "Beta 1 v9"

    const-string v23, "/storage/emulated/0/ROMs/gba/Pokemon Crown (Beta 1 v9).gba"

    const/16 v25, 0x0

    const/16 v28, 0xa

    const/16 v29, 0x0

    move-object/from16 v17, v1

    invoke-direct/range {v17 .. v31}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 5
    nop

    .line 27
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 28
    nop

    .line 29
    nop

    .line 30
    nop

    .line 31
    nop

    .line 32
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_unbound:I

    .line 33
    nop

    .line 34
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 27
    nop

    .line 35
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->EXPOSED_NOT_MAPPED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;

    .line 36
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_IVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 27
    const/16 v16, 0xc80

    const/16 v17, 0x0

    const-string v4, "pokemon_unbound"

    const-string v5, "game_boy_advance"

    const-string v6, "Pok\u00e9mon Unbound"

    const-string v7, "v2.1.1.1"

    const-string v9, "/storage/emulated/0/ROMs/gba/Pokemon Unbound (v2.1.1.1).gba"

    const/4 v11, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 5
    nop

    .line 38
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 39
    nop

    .line 40
    nop

    .line 41
    nop

    .line 42
    nop

    .line 43
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_emerald_rogue:I

    .line 44
    nop

    .line 45
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 38
    nop

    .line 46
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->EXPOSED_NOT_MAPPED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;

    .line 47
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_IVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 50
    nop

    .line 38
    const/16 v16, 0x880

    const-string v4, "pokemon_emerald_rogue"

    const-string v5, "game_boy_advance"

    const-string v6, "Pok\u00e9mon Emerald Rogue"

    const-string v7, "v2.2.1-EX"

    const-string v9, "/storage/emulated/0/ROMs/gba/Emerald Rogue (v2.2.1-EX).gba"

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 5
    nop

    .line 52
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 53
    nop

    .line 54
    nop

    .line 55
    nop

    .line 56
    nop

    .line 57
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_odyssey:I

    .line 58
    nop

    .line 59
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 52
    nop

    .line 60
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_IVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 61
    nop

    .line 52
    const/16 v16, 0x980

    const-string v4, "pokemon_odyssey"

    const-string v5, "game_boy_advance"

    const-string v6, "Pok\u00e9mon Odyssey"

    const-string v7, "v4.1"

    const-string v9, "/storage/emulated/0/ROMs/gba/odyssey v4.1.gba"

    const/4 v12, 0x0

    const/16 v14, 0x8

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 5
    nop

    .line 63
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 64
    nop

    .line 65
    nop

    .line 66
    nop

    .line 67
    nop

    .line 68
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_soulgold:I

    .line 69
    nop

    .line 70
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 63
    nop

    .line 71
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_EVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 72
    nop

    .line 63
    const-string v4, "pokemon_soulgold"

    const-string v5, "game_boy_advance"

    const-string v6, "Pok\u00e9mon SoulGold"

    const-string v7, "v1.1.4"

    const-string v9, "/storage/emulated/0/ROMs/gba/Pokemon-SoulGold-v1.4.gba"

    const/16 v14, 0x10

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 5
    nop

    .line 74
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 75
    nop

    .line 76
    nop

    .line 77
    nop

    .line 78
    nop

    .line 79
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_heart_and_soul:I

    .line 80
    nop

    .line 81
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 74
    nop

    .line 82
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_EVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 83
    nop

    .line 74
    const-string v4, "pokemon_heart_and_soul"

    const-string v5, "game_boy_advance"

    const-string v6, "Pok\u00e9mon Heart & Soul"

    const-string v7, "v2.0.4"

    const-string v9, "/storage/emulated/0/ROMs/gba/Pokemon Heart & Soul v2.0.4.gba"

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 5
    nop

    .line 85
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 86
    nop

    .line 87
    nop

    .line 88
    nop

    .line 89
    nop

    .line 90
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_dark_rising_1:I

    .line 91
    nop

    .line 92
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 85
    nop

    .line 93
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_IVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 85
    const/16 v16, 0xd80

    const-string v4, "pokemon_dark_rising_1"

    const-string v5, "game_boy_advance"

    const-string v6, "Pok\u00e9mon Dark Rising"

    const-string v7, "v1 (Kaizo)"

    const-string v9, "/storage/emulated/0/ROMs/gba/darkrising-kaizo-fixed.gba"

    const/4 v14, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 5
    nop

    .line 95
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 96
    nop

    .line 97
    nop

    .line 98
    nop

    .line 99
    nop

    .line 100
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_elysium_part_a:I

    .line 101
    nop

    .line 102
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 95
    nop

    .line 103
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_IVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 95
    const-string v4, "pokemon_elysium_part_a"

    const-string v5, "game_boy_advance"

    const-string v6, "Pok\u00e9mon Elysium: Part A"

    const-string v7, "v2.5.0"

    const-string v9, "/storage/emulated/0/ROMs/gba/elysium-a-v2.5.0.gba"

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 5
    nop

    .line 105
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 106
    nop

    .line 107
    nop

    .line 108
    nop

    .line 109
    nop

    .line 110
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_elysium_part_b:I

    .line 111
    nop

    .line 112
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 105
    nop

    .line 113
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_IVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 105
    const-string v4, "pokemon_elysium_part_b"

    const-string v5, "game_boy_advance"

    const-string v6, "Pok\u00e9mon Elysium: Part B"

    const-string v7, "v2.5.0"

    const-string v9, "/storage/emulated/0/ROMs/gba/elysium-b-v2.5.0.gba"

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 5
    nop

    .line 115
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 116
    nop

    .line 117
    nop

    .line 118
    nop

    .line 119
    nop

    .line 120
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_gaia:I

    .line 121
    nop

    .line 122
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 115
    nop

    .line 123
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_IVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 115
    const-string v4, "pokemon_gaia"

    const-string v5, "game_boy_advance"

    const-string v6, "Pok\u00e9mon Gaia"

    const-string v7, "v3.2"

    const-string v9, "/storage/emulated/0/ROMs/gba/Pokemon_Gaia_v3.2.gba"

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    .line 5
    nop

    .line 125
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 126
    nop

    .line 127
    nop

    .line 128
    nop

    .line 129
    nop

    .line 130
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_radical_red:I

    .line 131
    nop

    .line 132
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 125
    nop

    .line 133
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_IVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 125
    const-string v4, "pokemon_radical_red"

    const-string v5, "game_boy_advance"

    const-string v6, "Pok\u00e9mon Radical Red"

    const-string v7, "v4.1"

    const-string v9, "/storage/emulated/0/ROMs/gba/radicalred 4.1.gba"

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    .line 5
    nop

    .line 135
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 136
    nop

    .line 137
    nop

    .line 138
    nop

    .line 139
    nop

    .line 140
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_evolved:I

    .line 141
    nop

    .line 142
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 135
    nop

    .line 143
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_IVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 135
    const-string v4, "pokemon_evolved"

    const-string v5, "game_boy_advance"

    const-string v6, "Pok\u00e9mon Evolved"

    const-string v7, "Provided build"

    const-string v9, "/storage/emulated/0/ROMs/gba/evolved.gba"

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0xc

    aput-object v1, v0, v2

    .line 5
    nop

    .line 145
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 146
    nop

    .line 147
    nop

    .line 148
    nop

    .line 149
    nop

    .line 150
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_hlw:I

    .line 151
    nop

    .line 152
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 145
    nop

    .line 153
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_IVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 145
    const-string v4, "pokemon_hlw"

    const-string v5, "game_boy_advance"

    const-string v6, "Pok\u00e9mon HLW"

    const-string v7, "v0.3.19"

    const-string v9, "/storage/emulated/0/ROMs/gba/HLW v0.3.19.gba"

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0xd

    aput-object v1, v0, v2

    .line 5
    nop

    .line 155
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 156
    nop

    .line 157
    nop

    .line 158
    nop

    .line 159
    nop

    .line 160
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_odyssey_ii:I

    .line 161
    nop

    .line 162
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 155
    nop

    .line 163
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 164
    nop

    .line 155
    const/16 v16, 0x980

    const-string v4, "pokemon_odyssey_ii_demo"

    const-string v5, "game_boy_advance"

    const-string v6, "Pok\u00e9mon Odyssey II"

    const-string v7, "Demo v0.1.2"

    const-string v9, "/storage/emulated/0/ROMs/gba/odyssey-II-demo 0.1.2.gba"

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0xe

    aput-object v1, v0, v2

    .line 5
    nop

    .line 166
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 167
    nop

    .line 168
    nop

    .line 169
    nop

    .line 170
    nop

    .line 171
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_glazed:I

    .line 172
    nop

    .line 173
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 166
    nop

    .line 174
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_IVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 175
    nop

    .line 166
    const-string v4, "pokemon_glazed"

    const-string v5, "game_boy_advance"

    const-string v6, "Pok\u00e9mon Glazed"

    const-string v7, "Unofficial v9.1.0"

    const-string v9, "/storage/emulated/0/ROMs/gba/Pokemon Glazed.gba"

    const/16 v14, 0x10

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0xf

    aput-object v1, v0, v2

    .line 5
    nop

    .line 177
    sget-object v3, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;

    .line 178
    nop

    .line 179
    nop

    .line 180
    nop

    .line 181
    nop

    .line 177
    nop

    .line 182
    sget v9, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_hearth:I

    .line 177
    const/16 v10, 0x10

    const-string v4, "pokemon_hearth"

    const-string v5, "Pok\u00e9mon Hearth"

    const-string v6, "v0.1.22"

    const-string v7, "Hearth v0.1.22.gba"

    const/4 v8, 0x0

    invoke-static/range {v3 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->pokemonLive$default(Lcom/chimeragaming/pixelnavigator/GameRegistry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v1

    const/16 v2, 0x10

    aput-object v1, v0, v2

    .line 5
    nop

    .line 184
    sget-object v3, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;

    .line 185
    nop

    .line 186
    nop

    .line 187
    nop

    .line 188
    nop

    .line 184
    nop

    .line 189
    sget v9, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_palimpsest:I

    .line 184
    const-string v4, "pokemon_palimpsest"

    const-string v5, "Pok\u00e9mon Palimpsest"

    const-string v6, "v1.2"

    const-string v7, "palimpsest_version_1_2.gba"

    invoke-static/range {v3 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->pokemonLive$default(Lcom/chimeragaming/pixelnavigator/GameRegistry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v1

    const/16 v2, 0x11

    aput-object v1, v0, v2

    .line 5
    nop

    .line 191
    sget-object v3, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;

    .line 192
    nop

    .line 193
    nop

    .line 194
    nop

    .line 195
    nop

    .line 191
    nop

    .line 196
    sget v9, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_dreamstone_mysteries:I

    .line 191
    const-string v4, "pokemon_dreamstone_mysteries"

    const-string v5, "Pok\u00e9mon Dreamstone Mysteries"

    const-string v6, "Provided build"

    const-string v7, "Pokemon Dreamstone Mysteries.gba"

    invoke-static/range {v3 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->pokemonLive$default(Lcom/chimeragaming/pixelnavigator/GameRegistry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v1

    const/16 v2, 0x12

    aput-object v1, v0, v2

    .line 5
    nop

    .line 198
    sget-object v3, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;

    .line 199
    nop

    .line 200
    nop

    .line 201
    nop

    .line 202
    nop

    .line 198
    nop

    .line 203
    sget v9, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_lazarus:I

    .line 198
    const-string v4, "pokemon_lazarus"

    const-string v5, "Pok\u00e9mon Lazarus"

    const-string v6, "v2"

    const-string v7, "lazarus-v2.gba"

    invoke-static/range {v3 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->pokemonLive$default(Lcom/chimeragaming/pixelnavigator/GameRegistry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v12

    .line 204
    sget-object v22, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    const/16 v25, 0xdff

    const/16 v26, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    invoke-static/range {v12 .. v26}, Lcom/chimeragaming/pixelnavigator/GameProfile;->copy$default(Lcom/chimeragaming/pixelnavigator/GameProfile;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v1

    const/16 v2, 0x13

    aput-object v1, v0, v2

    .line 5
    nop

    .line 205
    sget-object v3, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;

    .line 206
    nop

    .line 207
    nop

    .line 208
    nop

    .line 209
    nop

    .line 205
    nop

    .line 210
    sget v9, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_elite_redux:I

    .line 205
    const-string v4, "pokemon_elite_redux"

    const-string v5, "Pok\u00e9mon Elite Redux"

    const-string v6, "v2.65 Beta 2"

    const-string v7, "elite-redux-v2.65-beta2.gba"

    invoke-static/range {v3 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->pokemonLive$default(Lcom/chimeragaming/pixelnavigator/GameRegistry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v1

    const/16 v2, 0x14

    aput-object v1, v0, v2

    .line 5
    nop

    .line 212
    sget-object v3, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;
    const-string v4, "pokemon_sunset_edition"
    const-string v5, "Pok\u00e9mon Sunset Edition"
    const-string v6, "v1.0.5"
    const-string v7, "Pokemon Sunset (1.0.5).gba"
    const/16 v9, 0x10
    const/4 v10, 0x0
    invoke-static/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->pokemonLaunchOnly$default(Lcom/chimeragaming/pixelnavigator/GameRegistry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v1

    const/16 v2, 0x15

    aput-object v1, v0, v2

    .line 5
    nop

    .line 213
    sget-object v3, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;

    .line 214
    nop

    .line 215
    nop

    .line 216
    nop

    .line 217
    nop

    .line 213
    nop

    .line 218
    sget v9, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_wishes_of_tomorrow_box:I

    .line 213
    const-string v4, "pokemon_wishes_of_tomorrow"

    const-string v5, "Pok\u00e9mon Wishes of Tomorrow"

    const-string v6, "v1.2.5"

    const-string v7, "Pokemon Wishes of Tomorrow.gba"

    const/16 v10, 0x10
    const/4 v11, 0x0

    invoke-static/range {v3 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->pokemonLive$default(Lcom/chimeragaming/pixelnavigator/GameRegistry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v12

    .line 221
    sget-object v22, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->SHINY_ONLY:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 213
    nop

    .line 219
    nop

    .line 221
    nop

    .line 220
    nop

    .line 222
    nop

    .line 219
    const/16 v25, 0x1ff

    const/16 v23, 0x6

    invoke-static/range {v12 .. v26}, Lcom/chimeragaming/pixelnavigator/GameProfile;->copy$default(Lcom/chimeragaming/pixelnavigator/GameProfile;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v1

    const/16 v2, 0x16

    aput-object v1, v0, v2

    .line 5
    nop

    .line 224
    sget-object v3, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;

    .line 225
    nop

    .line 226
    nop

    .line 227
    nop

    .line 228
    nop

    .line 224
    nop

    .line 229
    sget v9, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_emerald_seaglass:I

    .line 224
    const-string v4, "pokemon_emerald_seaglass"

    const-string v5, "Pok\u00e9mon Emerald Seaglass"

    const-string v6, "v3.0"

    const-string v7, "seaglass v3.0.gba"

    invoke-static/range {v3 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->pokemonLive$default(Lcom/chimeragaming/pixelnavigator/GameRegistry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v1

    const/16 v2, 0x17

    aput-object v1, v0, v2

    .line 5
    nop

    .line 231
    sget-object v3, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;

    .line 232
    nop

    .line 233
    nop

    .line 234
    nop

    .line 235
    nop

    .line 231
    nop

    .line 236
    sget v9, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_hyper_emerald:I

    .line 231
    const-string v4, "pokemon_hyper_emerald"

    const-string v5, "Pok\u00e9mon Hyper Emerald: Lost Artifacts"

    const-string v6, "v5.7 EN + QoL v1.2"

    const-string v7, "Hyper-Emerald-v5.7-EN-QoL-v1.2.gba"

    invoke-static/range {v3 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->pokemonLive$default(Lcom/chimeragaming/pixelnavigator/GameRegistry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v12

    .line 239
    sget-object v22, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_IVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 231
    nop

    .line 237
    nop

    .line 239
    nop

    .line 238
    nop

    .line 237
    const/16 v25, 0x9ff

    const/16 v23, 0x8

    invoke-static/range {v12 .. v26}, Lcom/chimeragaming/pixelnavigator/GameProfile;->copy$default(Lcom/chimeragaming/pixelnavigator/GameProfile;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v1

    const/16 v2, 0x18

    aput-object v1, v0, v2

    .line 5
    nop

    .line 241
    sget-object v3, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;

    .line 242
    nop

    .line 243
    nop

    .line 244
    nop

    .line 245
    nop

    .line 241
    nop

    .line 246
    sget v9, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_mariomon:I

    .line 241
    const-string v4, "mariomon"

    const-string v5, "Mariomon"

    const-string v6, "v1.5.1 Anniversary"

    const-string v7, "Sup.Mrmn (v1.5.1-Anniversary).gba"

    invoke-static/range {v3 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->pokemonLive$default(Lcom/chimeragaming/pixelnavigator/GameRegistry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v1

    const/16 v2, 0x19

    aput-object v1, v0, v2

    .line 5
    nop

    .line 248
    sget-object v3, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;

    .line 249
    nop

    .line 250
    nop

    .line 251
    nop

    .line 252
    nop

    .line 248
    const/16 v9, 0x10

    const/4 v10, 0x0

    const-string v4, "pokemon_water_blue"

    const-string v5, "Pok\u00e9mon Water Blue"

    const-string v6, "v1.4ml"

    const-string v7, "azul_agua_beta1.4ml.gba"

    invoke-static/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->pokemonLaunchOnly$default(Lcom/chimeragaming/pixelnavigator/GameRegistry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v1

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    .line 5
    nop

    .line 254
    sget-object v3, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;

    .line 255
    nop

    .line 256
    nop

    .line 257
    nop

    .line 258
    nop

    .line 259
    nop

    .line 260
    sget v9, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_crystal_awakening:I

    .line 254
    const-string v4, "pokemon_crystal_awakening"

    const-string v5, "Pok\u00e9mon Crystal Awakening"

    const-string v6, "v1.2.8"

    const-string v7, "crysawakening v1.2.8.gbc"

    const-string v8, "game_boy"

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->pokemonLive(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v10

    .line 261
    sget-object v20, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->SHINY_ONLY:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    const/16 v23, 0x9ff

    const/16 v24, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v21, 0x10

    const/16 v22, 0x0

    invoke-static/range {v10 .. v24}, Lcom/chimeragaming/pixelnavigator/GameProfile;->copy$default(Lcom/chimeragaming/pixelnavigator/GameProfile;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v1

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    .line 5
    nop

    .line 262
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 263
    nop

    .line 264
    nop

    .line 265
    nop

    .line 266
    nop

    .line 267
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_breath_of_fire_iii:I

    .line 268
    nop

    .line 269
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 270
    nop

    .line 271
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;

    .line 272
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 273
    nop

    .line 262
    const/16 v16, 0x800

    const-string v4, "breath_of_fire_iii"

    const-string v5, "playstation"

    const-string v6, "Breath of Fire III"

    const-string v7, "v1.1"

    const-string v9, "/storage/emulated/0/ROMs/psx/Breath of Fire III (v1.1).chd"

    const-string v11, "breath_of_fire"

    const/4 v14, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x1c

    aput-object v1, v0, v2

    .line 5
    nop

    .line 275
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 276
    nop

    .line 277
    nop

    .line 278
    nop

    .line 279
    nop

    .line 280
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_breath_of_fire_iv:I

    .line 281
    nop

    .line 282
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 283
    nop

    .line 284
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;

    .line 285
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 286
    nop

    .line 275
    const-string v4, "breath_of_fire_iv"

    const-string v5, "playstation"

    const-string v6, "Breath of Fire IV"

    const-string v7, "USA"

    const-string v9, "/storage/emulated/0/ROMs/psx/Breath of Fire IV.chd"

    const-string v11, "breath_of_fire"

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x1d

    aput-object v1, v0, v2

    .line 5
    nop

    .line 288
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 289
    nop

    .line 290
    nop

    .line 291
    nop

    .line 292
    nop

    .line 293
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_dragon_ball_z_legacy_of_goku:I

    .line 294
    nop

    .line 295
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 296
    nop

    .line 297
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;

    .line 298
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 299
    nop

    .line 288
    const-string v4, "dragon_ball_z_legacy_of_goku"

    const-string v5, "game_boy_advance"

    const-string v6, "Dragon Ball Z: The Legacy of Goku"

    const-string v7, "USA"

    const-string v9, "/storage/emulated/0/ROMs/gba/Dragon Ball Z - The Legacy of Goku (USA).gba"

    const-string v11, "jrpg"

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x1e

    aput-object v1, v0, v2

    .line 5
    nop

    .line 301
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 302
    nop

    .line 303
    nop

    .line 304
    nop

    .line 305
    nop

    .line 306
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_metroid_fusion:I

    .line 307
    nop

    .line 308
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 309
    nop

    .line 310
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;

    .line 311
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 312
    nop

    .line 301
    const-string v4, "metroid_fusion"

    const-string v5, "game_boy_advance"

    const-string v6, "Metroid Fusion"

    const-string v7, "USA"

    const-string v9, "/storage/emulated/0/ROMs/gba/Metroid Fusion (USA).gba"

    const-string v11, "metroid"

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x1f

    aput-object v1, v0, v2

    .line 5
    nop

    .line 314
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 315
    nop

    .line 316
    nop

    .line 317
    nop

    .line 318
    nop

    .line 319
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_kingdom_hearts_chain_of_memories_box:I

    .line 320
    nop

    .line 321
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 322
    nop

    .line 323
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;

    .line 324
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 325
    nop

    .line 314
    const-string v4, "kingdom_hearts_chain_of_memories"

    const-string v5, "game_boy_advance"

    const-string v6, "Kingdom Hearts: Chain of Memories"

    const-string v7, "USA"

    const-string v9, "/storage/emulated/0/ROMs/gba/Kingdom Hearts - Chain of Memories (USA).gba"

    const-string v11, "kingdom_hearts"

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x20

    aput-object v1, v0, v2

    .line 5
    nop

    .line 327
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 328
    nop

    .line 329
    nop

    .line 330
    nop

    .line 331
    nop

    .line 332
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_castlevania_circle_of_the_moon:I

    .line 333
    nop

    .line 334
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 335
    nop

    .line 327
    nop

    .line 336
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 337
    nop

    .line 327
    const/16 v16, 0x900

    const-string v4, "castlevania_circle_of_the_moon"

    const-string v5, "game_boy_advance"

    const-string v6, "Castlevania: Circle of the Moon"

    const-string v7, "USA"

    const-string v9, "/storage/emulated/0/ROMs/gba/Castlevania - Circle of the Moon (USA).gba"

    const-string v11, "castlevania"

    const/4 v12, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x21

    aput-object v1, v0, v2

    .line 5
    nop

    .line 339
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 340
    nop

    .line 341
    nop

    .line 342
    nop

    .line 343
    nop

    .line 344
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_dragon_ball_z_legacy_of_goku_ii:I

    .line 345
    nop

    .line 346
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 347
    nop

    .line 339
    nop

    .line 348
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 349
    nop

    .line 339
    const-string v4, "dragon_ball_z_legacy_of_goku_ii"

    const-string v5, "game_boy_advance"

    const-string v6, "Dragon Ball Z: The Legacy of Goku II"

    const-string v7, "USA"

    const-string v9, "/storage/emulated/0/ROMs/gba/Dragon Ball Z - The Legacy of Goku II (USA).gba"

    const-string v11, "jrpg"

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x22

    aput-object v1, v0, v2

    .line 5
    nop

    .line 351
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 352
    nop

    .line 353
    nop

    .line 354
    nop

    .line 355
    nop

    .line 356
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_dragon_ball_z_buus_fury:I

    .line 357
    nop

    .line 358
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 359
    nop

    .line 360
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;

    .line 361
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 362
    nop

    .line 351
    const/16 v16, 0x800

    const-string v4, "dragon_ball_z_buus_fury"

    const-string v5, "game_boy_advance"

    const-string v6, "Dragon Ball Z: Buu\'s Fury"

    const-string v7, "USA"

    const-string v9, "/storage/emulated/0/ROMs/gba/Dragonball Z - Buu\'s Fury.GBA"

    const-string v11, "jrpg"

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x23

    aput-object v1, v0, v2

    .line 5
    nop

    .line 364
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 365
    nop

    .line 366
    nop

    .line 367
    nop

    .line 368
    nop

    .line 369
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_megaman_battle_network:I

    .line 370
    nop

    .line 371
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 372
    nop

    .line 373
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;

    .line 374
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 375
    nop

    .line 364
    const-string v4, "mega_man_battle_network"

    const-string v5, "game_boy_advance"

    const-string v6, "Mega Man Battle Network 1"

    const-string v7, "USA"

    const-string v9, "/storage/emulated/0/ROMs/gba/Mega Man Battle Network (USA).gba"

    const-string v11, "megaman"

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x24

    aput-object v1, v0, v2

    .line 5
    nop

    .line 377
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 378
    nop

    .line 379
    nop

    .line 380
    nop

    .line 381
    nop

    .line 382
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_zelda_minish_cap:I

    .line 383
    nop

    .line 384
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 385
    nop

    .line 377
    nop

    .line 386
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 387
    nop

    .line 377
    const/16 v16, 0x900

    const-string v4, "zelda_minish_cap"

    const-string v5, "game_boy_advance"

    const-string v6, "The Legend of Zelda: The Minish Cap"

    const-string v7, "USA"

    const-string v9, "/storage/emulated/0/ROMs/gba/Legend of Zelda, The - The Minish Cap (USA).gba"

    const-string v11, "zelda"

    const/4 v12, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v2, 0x25

    aput-object v1, v0, v2

    .line 5
    nop

    .line 389


    .line 5
    nop

    .line 395


    .line 5
    nop

    .line 4

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "castlevania_aria_of_sorrow"
    const-string v5, "game_boy_advance"
    const-string v6, "Castlevania: Aria of Sorrow"
    const-string v7, "USA Rev 0"
    const v8, 0x7f0700c1
    const-string v9, "/storage/emulated/0/ROMs/gba/Castlevania - Aria of Sorrow (USA).gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "castlevania"
    const/4 v12, 0x0
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    const/16 v16, 0x900
    const/16 v17, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const/16 v2, 0x26
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "castlevania_harmony_of_dissonance"
    const-string v5, "game_boy_advance"
    const-string v6, "Castlevania: Harmony of Dissonance"
    const-string v7, "USA Rev 0"
    const v8, 0x7f0700c2
    const-string v9, "/storage/emulated/0/ROMs/gba/Castlevania - Harmony of Dissonance (USA).gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "castlevania"
    const/4 v12, 0x0
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    const/16 v16, 0x900
    const/16 v17, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v17}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const/16 v2, 0x27
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "metroid_classic_nes"
    const-string v5, "game_boy_advance"
    const-string v6, "Classic NES Series: Metroid"
    const-string v7, "USA / Europe Rev 0"
    const v8, 0x7f0700c3
    const-string v9, "/storage/emulated/0/ROMs/gba/Classic NES Series - Metroid.gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "metroid"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x28
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "metroid_zero_mission"
    const-string v5, "game_boy_advance"
    const-string v6, "Metroid: Zero Mission"
    const-string v7, "USA Rev 0"
    const v8, 0x7f0700c4
    const-string v9, "/storage/emulated/0/ROMs/gba/Metroid - Zero Mission.gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "metroid"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x29
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "breath_of_fire_gba"
    const-string v5, "game_boy_advance"
    const-string v6, "Breath of Fire"
    const-string v7, "USA Rev 0"
    const v8, 0x7f0700c5
    const-string v9, "/storage/emulated/0/ROMs/gba/Breath of Fire (USA).gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "breath_of_fire"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x2a
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "golden_sun"
    const-string v5, "game_boy_advance"
    const-string v6, "Golden Sun"
    const-string v7, "USA rev 0"
    const v8, 0x7f0700c9
    const-string v9, "/storage/emulated/0/ROMs/gba/Golden Sun.gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "golden_sun"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x2b
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "breath_of_fire_dragon_quarter"
    const-string v5, "playstation_2"
    const-string v6, "Breath of Fire: Dragon Quarter"
    const-string v7, "USA"
    const v8, 0x7f0700c8
    const-string v9, "/storage/emulated/0/ROMs/ps2/Breath of Fire - Dragon Quarter (USA).chd"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "breath_of_fire"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x2c
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "mega_man_battle_network_2"
    const-string v5, "game_boy_advance"
    const-string v6, "Mega Man Battle Network 2"
    const-string v7, "Relocalized v1.01"
    const v8, 0x7f0700ca
    const-string v9, "/storage/emulated/0/ROMs/gba/Megaman - Battle Network 2 (USA) [T-En by Vgperson v1.01] [Relocalized].gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "megaman"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x2d
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "mega_man_battle_network_3_blue"
    const-string v5, "game_boy_advance"
    const-string v6, "Mega Man Battle Network 3: Blue Version"
    const-string v7, "USA"
    const v8, 0x7f0700cb
    const-string v9, "/storage/emulated/0/ROMs/gba/Megaman Battle Network 3 - Blue Version (U).gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "megaman"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x2e
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "mega_man_battle_network_4_red_sun"
    const-string v5, "game_boy_advance"
    const-string v6, "Mega Man Battle Network 4: Red Sun"
    const-string v7, "USA"
    const v8, 0x7f0700cc
    const-string v9, "/storage/emulated/0/ROMs/gba/Megaman Battle Network 4 - Red Sun (U).gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "megaman"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x2f
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "mega_man_battle_network_5_team_colonel"
    const-string v5, "game_boy_advance"
    const-string v6, "Mega Man Battle Network 5: Team Colonel"
    const-string v7, "USA"
    const v8, 0x7f0700cd
    const-string v9, "/storage/emulated/0/ROMs/gba/Mega Man Battle Network 5 - Team Colonel (USA).gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "megaman"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x30
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "mega_man_battle_network_6_cybeast_gregar"
    const-string v5, "game_boy_advance"
    const-string v6, "Mega Man Battle Network 6: Cybeast Gregar"
    const-string v7, "USA"
    const v8, 0x7f0700ce
    const-string v9, "/storage/emulated/0/ROMs/gba/Megaman Battle Network 6 - Cybeast Gregar (U).gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "megaman"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x31
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "super_mario_bros_deluxe"
    const-string v5, "game_boy"
    const-string v6, "Super Mario Bros. Deluxe"
    const-string v7, "v1.1"
    const v8, 0x7f0700cf
    const-string v9, "/storage/emulated/0/ROMs/gb/Super Mario Bros. Deluxe_v1.1.gbc"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "mario"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x32
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "zelda_oracle_of_seasons"
    const-string v5, "game_boy"
    const-string v6, "Oracle of Seasons"
    const-string v7, "USA"
    const v8, 0x7f0700d1
    const-string v9, "/storage/emulated/0/ROMs/gb/The Legend of Zelda - Oracle of Seasons.gbc"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "zelda"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x33
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "zelda_oracle_of_ages"
    const-string v5, "game_boy"
    const-string v6, "Oracle of Ages"
    const-string v7, "USA"
    const v8, 0x7f0700d2
    const-string v9, "/storage/emulated/0/ROMs/gb/The Legend of Zelda - Oracle of Ages.gbc"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "zelda"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x34
    aput-object v1, v0, v2

    sget-object v3, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;
    const-string v4, "pokemon_eclat_pourpre"
    const-string v5, "Pok\u00e9mon \u00c9clat Pourpre"
    const-string v6, "v2.0.1"
    const-string v7, "Pokemon Version Eclat Pourpre V-2-0-1.gba"
    const-string v8, "game_boy_advance"
    const/16 v9, 0x10
    const/4 v10, 0x0
    invoke-static/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->pokemonLaunchOnly$default(Lcom/chimeragaming/pixelnavigator/GameRegistry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;
    move-result-object v1
    move-object v11, v1
    const/4 v12, 0x0
    const/4 v13, 0x0
    const/4 v14, 0x0
    const/4 v15, 0x0
    const/16 v16, 0x0
    const/16 v17, 0x0
    const/16 v18, 0x0
    const/16 v19, 0x0
    const/16 v20, 0x0
    sget-object v21, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->SHINY_ONLY:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/16 v22, 0x0
    const/16 v23, 0x0
    const/16 v24, 0xdff
    const/16 v25, 0x0
    invoke-static/range {v11 .. v25}, Lcom/chimeragaming/pixelnavigator/GameProfile;->copy$default(Lcom/chimeragaming/pixelnavigator/GameProfile;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;
    move-result-object v1
    const/16 v2, 0x35
    aput-object v1, v0, v2

    sget-object v3, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;
    const-string v4, "pokemon_team_rocket_edition_dragonsden"
    const-string v5, "Pok\u00e9mon Team Rocket Edition (Dragonsden)"
    const-string v6, "johto-2025-04-30"
    const-string v7, "TRE Johto Release April 30, 2025.gba"
    const-string v8, "game_boy_advance"
    const/16 v9, 0x10
    const/4 v10, 0x0
    invoke-static/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->pokemonLaunchOnly$default(Lcom/chimeragaming/pixelnavigator/GameRegistry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;
    move-result-object v1
    move-object v11, v1
    const/4 v12, 0x0
    const/4 v13, 0x0
    const/4 v14, 0x0
    const/4 v15, 0x0
    const/16 v16, 0x0
    const/16 v17, 0x0
    const/16 v18, 0x0
    const/16 v19, 0x0
    const/16 v20, 0x0
    sget-object v21, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->SHINY_ONLY:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/16 v22, 0x0
    const/16 v23, 0x0
    const/16 v24, 0xdff
    const/16 v25, 0x0
    invoke-static/range {v11 .. v25}, Lcom/chimeragaming/pixelnavigator/GameProfile;->copy$default(Lcom/chimeragaming/pixelnavigator/GameProfile;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;
    move-result-object v1
    const/16 v2, 0x36
    aput-object v1, v0, v2


    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "zelda_a_link_to_the_past_gba"
    const-string v5, "game_boy_advance"
    const-string v6, "A Link to the Past GBA"
    const-string v7, "USA Definitive"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->ic_category_zelda:I
    const-string v9, "/storage/emulated/0/ROMs/gba/Zelda_ALttP_GBA_Definitive.gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "zelda"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x37
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "breath_of_fire_ii_gba"
    const-string v5, "game_boy_advance"
    const-string v6, "Breath of Fire II"
    const-string v7, "Europe Fresh Fire + Sound"
    const v8, 0x7f0700d3
    const-string v9, "/storage/emulated/0/ROMs/gba/Breath of Fire II - Fresh Fire + Sound (Europe).gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "breath_of_fire"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x38
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "final_fantasy_i_ii_dawn_of_souls_mob22"
    const-string v5, "game_boy_advance"
    const-string v6, "Final Fantasy I & II: Dawn of Souls"
    const-string v7, "USA - Mod of Balance 2.2 Enhanced"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I
    const-string v9, "/storage/emulated/0/ROMs/gba/Final Fantasy I & II - Dawn of Souls (USA) - Mod of Balance 2.2 Enhanced.gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "final_fantasy"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x39
    aput-object v1, v0, v2
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "dragon_warrior_i_ii"
    const-string v5, "game_boy"
    const-string v6, "Dragon Warrior I & II"
    const-string v7, "USA - SGB Enhanced"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I
    const-string v9, "/storage/emulated/0/ROMs/gb/Dragon Warrior I & II (USA) (SGB Enhanced).gbc"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "dragon_quest"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x3a
    aput-object v1, v0, v2
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "final_fantasy_iv_advance"
    const-string v5, "game_boy_advance"
    const-string v6, "Final Fantasy IV Advance"
    const-string v7, "USA / Bit Improvement 1.0a"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I
    const-string v9, "/storage/emulated/0/ROMs/gba/Final Fantasy IV Advance (USA) - Bit Improvement v1.0a.gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "final_fantasy"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x3b
    aput-object v1, v0, v2
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "final_fantasy_v_advance"
    const-string v5, "game_boy_advance"
    const-string v6, "Final Fantasy V Advance"
    const-string v7, "USA / Ian's Balance Hack 1.21 + Treasure Table Fix"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I
    const-string v9, "/storage/emulated/0/ROMs/gba/Final Fantasy V Advance (USA) - Ians Balance Hack v1.21 + Treasure Table Fix.gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "final_fantasy"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x3c
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "final_fantasy_vi_advance"
    const-string v5, "game_boy_advance"
    const-string v6, "Final Fantasy VI Advance"
    const-string v7, "Europe / Sound Restoration 2.1"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I
    const-string v9, "/storage/emulated/0/ROMs/gba/Final Fantasy VI Advance (Europe) - Sound Restoration v2.1.gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "final_fantasy"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x3d
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "dragon_warrior_iii"
    const-string v5, "game_boy"
    const-string v6, "Dragon Warrior III"
    const-string v7, "USA / Game Boy Color"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I
    const-string v9, "/storage/emulated/0/ROMs/gb/Dragon Warrior III (USA).gbc"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "dragon_quest"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x3e
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "final_fantasy_iii_nes"
    const-string v5, "nes"
    const-string v6, "Final Fantasy III"
    const-string v7, "English / Chaos Rush 1.3"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I
    const-string v9, "/storage/emulated/0/ROMs/nes/Final Fantasy III (Japan) (En) (v1.3) (Chaos Rush).nes"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "final_fantasy"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x3f
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "pokemon_monomyth"
    const-string v5, "game_boy_advance"
    const-string v6, "Pok\u00e9mon Monomyth"
    const-string v7, "v1.0"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_pokemon_monomyth:I
    const-string v9, "/storage/emulated/0/ROMs/gba/monomyth_v1_0.gba"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "pokemon"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->SHINY_ONLY:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/16 v14, 0x8
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x40
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "dragon_quest_iv"
    const-string v5, "playstation"
    const-string v6, "Dragon Quest IV"
    const-string v7, "English v1.3"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_dragon_quest_iv:I
    const-string v9, "/storage/emulated/0/ROMs/psx/Dragon Quest IV (English v1.3).chd"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "dragon_quest"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x41
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "dragon_quest_v_ps2"
    const-string v5, "playstation_2"
    const-string v6, "Dragon Quest V"
    const-string v7, "English v1.2 - DQ Naming"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_dragon_quest_v_ps2:I
    const-string v9, "/storage/emulated/0/ROMs/ps2/Dragon Quest V (English v1.2 - DQ Naming).chd"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "dragon_quest"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x42
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "bards_tale_nes"
    const-string v5, "nes"
    const-string v6, "The Bard's Tale"
    const-string v7, "USA"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I
    const-string v9, "/storage/emulated/0/ROMs/nes/Bard's Tale, The (USA).nes"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "bards_tale"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x43
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "might_and_magic_nes"
    const-string v5, "nes"
    const-string v6, "Might & Magic: Secret of the Inner Sanctum"
    const-string v7, "USA"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I
    const-string v9, "/storage/emulated/0/ROMs/nes/Might & Magic - Secret of the Inner Sanctum (USA).nes"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "might_magic"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x44
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "wizardry_proving_grounds_nes"
    const-string v5, "nes"
    const-string v6, "Wizardry: Proving Grounds of the Mad Overlord"
    const-string v7, "USA"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I
    const-string v9, "/storage/emulated/0/ROMs/nes/Wizardry - Proving Grounds of the Mad Overlord (USA).nes"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "wizardry"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x45
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "wizardry_knight_of_diamonds_nes"
    const-string v5, "nes"
    const-string v6, "Wizardry: Knight of Diamonds"
    const-string v7, "USA"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I
    const-string v9, "/storage/emulated/0/ROMs/nes/Wizardry - Knight of Diamonds - The Second Scenario (USA).nes"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "wizardry"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x46
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "wizardry_legacy_of_llylgamyn_nes"
    const-string v5, "nes"
    const-string v6, "Wizardry III: Legacy of Llylgamyn"
    const-string v7, "English menu translation v1.1"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I
    const-string v9, "/storage/emulated/0/ROMs/nes/Wizardry III - Legacy of Llylgamyn (Japan) [T-En by MrRichard999 v1.1].nes"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "wizardry"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x47
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "swords_and_serpents_nes"
    const-string v5, "nes"
    const-string v6, "Swords and Serpents"
    const-string v7, "USA"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I
    const-string v9, "/storage/emulated/0/ROMs/nes/Swords and Serpents (USA).nes"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "swords_serpents"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x48
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "pool_of_radiance_nes"
    const-string v5, "nes"
    const-string v6, "Pool of Radiance"
    const-string v7, "USA"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I
    const-string v9, "/storage/emulated/0/ROMs/nes/AD&D Pool of Radiance (U).nes"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "advanced_dungeons_dragons"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x49
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "dragon_wars_nes"
    const-string v5, "nes"
    const-string v6, "Dragon Wars"
    const-string v7, "USA Prototype"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I
    const-string v9, "/storage/emulated/0/ROMs/nes/Dragon Wars (USA) (Proto).nes"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "dragon_wars"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x4a
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "jak_precursor_legacy_ps2"
    const-string v5, "playstation_2"
    const-string v6, "Jak and Daxter: The Precursor Legacy"
    const-string v7, "USA - RA Debug Patch"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_jak_precursor_legacy_ps2:I
    const-string v9, "/storage/emulated/0/ROMs/ps2/Jak and Daxter - The Precursor Legacy (USA) (RA Debug Patch).chd"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "jak_and_daxter"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x4b
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "jak_ii_ps2"
    const-string v5, "playstation_2"
    const-string v6, "Jak II"
    const-string v7, "USA v1.00 - RA Debug Patch"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_jak_ii_ps2:I
    const-string v9, "/storage/emulated/0/ROMs/ps2/Jak II (USA) (v1.00) (RA Debug Patch).chd"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LAUNCH_ONLY:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "jak_and_daxter"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x4c
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "jak_3_ps2"
    const-string v5, "playstation_2"
    const-string v6, "Jak 3"
    const-string v7, "USA - RA Debug Patch"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_jak_3_ps2:I
    const-string v9, "/storage/emulated/0/ROMs/ps2/Jak 3 (USA) (RA Debug Patch).chd"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LAUNCH_ONLY:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "jak_and_daxter"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x4d
    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameProfile;
    const-string v4, "jak_lost_frontier_ps2"
    const-string v5, "playstation_2"
    const-string v6, "Jak and Daxter: The Lost Frontier"
    const-string v7, "USA"
    sget v8, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_jak_lost_frontier_ps2:I
    const-string v9, "/storage/emulated/0/ROMs/ps2/Jak and Daxter - The Lost Frontier (USA).chd"
    sget-object v10, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LAUNCH_ONLY:Lcom/chimeragaming/pixelnavigator/TrackingSupport;
    const-string v11, "jak_and_daxter"
    sget-object v12, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->NOT_IMPLEMENTED:Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;
    const/4 v14, 0x0
    const/4 v15, 0x0
    move-object v3, v1
    invoke-direct/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZ)V
    const/16 v2, 0x4e
    aput-object v1, v0, v2

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "getDisplayName"
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->sorted(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/GameRegistry;->games:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final nonPokemonPlaceholder(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/GameProfile;
    .locals 16
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "displayName"    # Ljava/lang/String;
    .param p3, "categoryId"    # Ljava/lang/String;

    .line 451
    new-instance v15, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 452
    nop

    .line 453
    nop

    .line 454
    nop

    .line 455
    nop

    .line 456
    sget v5, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I

    .line 457
    nop

    .line 458
    sget-object v7, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->COMING_SOON:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 459
    nop

    .line 451
    nop

    .line 460
    sget-object v10, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->NOT_APPLICABLE:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 461
    nop

    .line 451
    const/16 v13, 0x900

    const/4 v14, 0x0

    const-string v2, "game_boy_advance"

    const-string v4, "Placeholder"

    const/4 v6, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v0, v15

    move-object/from16 v1, p1

    move-object/from16 v3, p2

    move-object/from16 v8, p3

    invoke-direct/range {v0 .. v14}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 462
    return-object v15
.end method

.method private final pokemonComingSoon(Ljava/lang/String;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/GameProfile;
    .locals 16
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "displayName"    # Ljava/lang/String;

    .line 441
    new-instance v15, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 442
    nop

    .line 443
    nop

    .line 444
    nop

    .line 445
    nop

    .line 446
    sget v5, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I

    .line 447
    nop

    .line 448
    sget-object v7, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->COMING_SOON:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 441
    const/16 v13, 0xf80

    const/4 v14, 0x0

    const-string v2, "game_boy_advance"

    const-string v4, "Coming soon"

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v0, v15

    move-object/from16 v1, p1

    move-object/from16 v3, p2

    invoke-direct/range {v0 .. v14}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 449
    return-object v15
.end method

.method private final pokemonLaunchOnly(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/GameProfile;
    .locals 18
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "displayName"    # Ljava/lang/String;
    .param p3, "version"    # Ljava/lang/String;
    .param p4, "romFileName"    # Ljava/lang/String;
    .param p5, "systemId"    # Ljava/lang/String;

    .line 413
    new-instance v15, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 414
    nop

    .line 415
    nop

    .line 416
    nop

    .line 417
    nop

    .line 418
    sget v5, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I

    .line 419
    const-string v0, "game_boy"

    move-object/from16 v14, p5

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "gbc"

    goto :goto_0

    :cond_0
    const-string v0, "gba"

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/storage/emulated/0/ROMs/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v13, p4

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 420
    sget-object v7, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 413
    const/16 v16, 0xf80

    const/16 v17, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v0, v15

    move-object/from16 v1, p1

    move-object/from16 v2, p5

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v13, v16

    move-object/from16 v14, v17

    invoke-direct/range {v0 .. v14}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 421
    return-object v15
.end method

.method static synthetic pokemonLaunchOnly$default(Lcom/chimeragaming/pixelnavigator/GameRegistry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;
    .locals 6

    .line 407
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    .line 412
    const-string p5, "game_boy_advance"

    move-object v5, p5

    goto :goto_0

    .line 407
    :cond_0
    move-object v5, p5

    :goto_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->pokemonLaunchOnly(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object p0

    return-object p0
.end method

.method private final pokemonLive(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/chimeragaming/pixelnavigator/GameProfile;
    .locals 18
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "displayName"    # Ljava/lang/String;
    .param p3, "version"    # Ljava/lang/String;
    .param p4, "romFileName"    # Ljava/lang/String;
    .param p5, "systemId"    # Ljava/lang/String;
    .param p6, "artworkRes"    # I

    .line 430
    new-instance v15, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 431
    nop

    .line 432
    nop

    .line 433
    nop

    .line 434
    nop

    .line 435
    nop

    .line 436
    const-string v0, "game_boy"

    move-object/from16 v14, p5

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "gbc"

    goto :goto_0

    :cond_0
    const-string v0, "gba"

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/storage/emulated/0/ROMs/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v13, p4

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 437
    sget-object v7, Lcom/chimeragaming/pixelnavigator/TrackingSupport;->LIVE:Lcom/chimeragaming/pixelnavigator/TrackingSupport;

    .line 430
    nop

    .line 438
    sget-object v10, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->MAX_IVS:Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    .line 430
    const/16 v16, 0xd80

    const/16 v17, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v0, v15

    move-object/from16 v1, p1

    move-object/from16 v2, p5

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p6

    move/from16 v13, v16

    move-object/from16 v14, v17

    invoke-direct/range {v0 .. v14}, Lcom/chimeragaming/pixelnavigator/GameProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/TrackingSupport;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 439
    return-object v15
.end method

.method static synthetic pokemonLive$default(Lcom/chimeragaming/pixelnavigator/GameRegistry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/GameProfile;
    .locals 7

    .line 423
    and-int/lit8 p8, p7, 0x10

    if-eqz p8, :cond_0

    .line 428
    const-string p5, "game_boy_advance"

    move-object v5, p5

    goto :goto_0

    .line 423
    :cond_0
    move-object v5, p5

    :goto_0
    and-int/lit8 p5, p7, 0x20

    if-eqz p5, :cond_1

    .line 429
    sget p6, Lcom/chimeragaming/pixelnavigator/R$drawable;->game_no_box_art:I

    move v6, p6

    goto :goto_1

    .line 423
    :cond_1
    move v6, p6

    :goto_1
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->pokemonLive(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final find(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/GameProfile;
    .locals 7
    .param p1, "id"    # Ljava/lang/String;

    .line 405
    sget-object v0, Lcom/chimeragaming/pixelnavigator/GameRegistry;->games:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 471
    .local v1, "$i$f$firstOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .local v4, "it":Lcom/chimeragaming/pixelnavigator/GameProfile;
    const/4 v5, 0x0

    .line 405
    .local v5, "$i$a$-firstOrNull-GameRegistry$find$1":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    .line 471
    .end local v4    # "it":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local v5    # "$i$a$-firstOrNull-GameRegistry$find$1":I
    if-eqz v4, :cond_0

    goto :goto_0

    .line 472
    .end local v3    # "element$iv":Ljava/lang/Object;
    :cond_1
    const/4 v3, 0x0

    .end local v0    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$firstOrNull":I
    :goto_0
    check-cast v3, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 405
    return-object v3
.end method

.method public final forSystem(Ljava/lang/String;)Ljava/util/List;
    .locals 10
    .param p1, "systemId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/GameProfile;",
            ">;"
        }
    .end annotation

    const-string v0, "systemId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 402
    sget-object v0, Lcom/chimeragaming/pixelnavigator/GameRegistry;->games:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 465
    .local v1, "$i$f$filter":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 466
    .local v4, "$i$f$filterTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .local v7, "it":Lcom/chimeragaming/pixelnavigator/GameProfile;
    const/4 v8, 0x0

    .line 402
    .local v8, "$i$a$-filter-GameRegistry$forSystem$1":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getSystemId()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    .line 466
    .end local v7    # "it":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local v8    # "$i$a$-filter-GameRegistry$forSystem$1":I
    if-eqz v7, :cond_0

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 467
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterTo":I
    check-cast v2, Ljava/util/List;

    .line 465
    nop

    .line 402
    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter":I
    return-object v2
.end method

.method public final forSystem(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 10
    .param p1, "systemId"    # Ljava/lang/String;
    .param p2, "categoryId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/GameProfile;",
            ">;"
        }
    .end annotation

    const-string v0, "systemId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "categoryId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 404
    sget-object v0, Lcom/chimeragaming/pixelnavigator/GameRegistry;->games:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 468
    .local v1, "$i$f$filter":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 469
    .local v4, "$i$f$filterTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .local v7, "it":Lcom/chimeragaming/pixelnavigator/GameProfile;
    const/4 v8, 0x0

    .line 404
    .local v8, "$i$a$-filter-GameRegistry$forSystem$2":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getSystemId()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getCategoryId()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    const/4 v9, 0x1

    goto :goto_1

    :cond_1
    const/4 v9, 0x0

    .line 469
    .end local v7    # "it":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local v8    # "$i$a$-filter-GameRegistry$forSystem$2":I
    :goto_1
    if-eqz v9, :cond_0

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 470
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterTo":I
    check-cast v2, Ljava/util/List;

    .line 468
    nop

    .line 404
    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter":I
    return-object v2
.end method

.method public final getGames()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/GameProfile;",
            ">;"
        }
    .end annotation

    .line 4
    sget-object v0, Lcom/chimeragaming/pixelnavigator/GameRegistry;->games:Ljava/util/List;

    return-object v0
.end method
