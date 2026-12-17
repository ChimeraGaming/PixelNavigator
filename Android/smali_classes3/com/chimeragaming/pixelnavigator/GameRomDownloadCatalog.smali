.class public final Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog;
.super Ljava/lang/Object;
.source "GameRomDownloadCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\nB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0008\u001a\u0004\u0018\u00010\u00072\u0006\u0010\t\u001a\u00020\u0006R\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog;",
        "",
        "<init>",
        "()V",
        "entries",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;",
        "entry",
        "gameId",
        "Entry",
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
.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog;

.field private static final entries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog;

    .line 11
    nop

    .line 12
    const/16 v0, 0x4d

    new-array v0, v0, [Lkotlin/Pair;

    new-instance v7, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const/4 v5, 0x4

    const/4 v6, 0x0

    const-string v2, "https://mega.nz/file/psAWQDSL#ZrPFvf7jjJxYKUqoUShCpFF6QdtcRcopaoRv9Npxic8"

    const-string v3, "Clover v1.3.3.gba"

    const/4 v4, 0x0

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v1, "pokemon_clover"

    invoke-static {v1, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 13
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const/4 v7, 0x4

    const/4 v8, 0x0

    const-string v4, "https://mega.nz/file/cpQmlY6A#t1RnDy4JK-xXc34o_ZmvKnGPkSyKEPdU-ZaN8pR8YVc"

    const-string v5, "darkrising-kaizo-fixed.gba"

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v3, "pokemon_dark_rising_1"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    .line 12
    nop

    .line 14
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const/4 v8, 0x4

    const/4 v9, 0x0

    const-string v5, "https://mega.nz/file/Fw5nQTxZ#C7dxtSOuUJPwXla4kF9pZVhahDR688Qjp2z8TeZ5wLg"

    const-string v6, "Breath of Fire III (v1.1).chd"

    const/4 v7, 0x0

    move-object v4, v1

    invoke-direct/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v4, "breath_of_fire_iii"

    invoke-static {v4, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v0, v4

    .line 12
    nop

    .line 15
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const/4 v9, 0x4

    const/4 v10, 0x0

    const-string v6, "https://mega.nz/file/NtIVmZ7D#Hm0afgN7pG_0qsqSu0vGL3_i9h7gCHst-hE1bjinLg4"

    const-string v7, "Breath of Fire IV.chd"

    const/4 v8, 0x0

    move-object v5, v1

    invoke-direct/range {v5 .. v10}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "breath_of_fire_iv"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v5, 0x3

    aput-object v1, v0, v5

    .line 12
    nop

    .line 16
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    .line 17
    nop

    .line 18
    nop

    .line 16
    const/4 v10, 0x4

    const/4 v11, 0x0

    const-string v7, "https://mega.nz/file/V4ZlGTjb#3A5lN3hkFOUm7ltOh-XRO_h98wuXb2o7zWiNLtxNNKk"

    const-string v8, "Castlevania - Circle of the Moon (USA).gba"

    const/4 v9, 0x0

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "castlevania_circle_of_the_moon"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v5, 0x4

    aput-object v1, v0, v5

    .line 12
    nop

    .line 20
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/I4IEgYoR#tsXk7uiTIYu3pyEwexjwowF2k59WJbxGKaXsi8ifxkQ"

    const-string v8, "Dragon Ball Z - The Legacy of Goku (USA).gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "dragon_ball_z_legacy_of_goku"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v5, 0x5

    aput-object v1, v0, v5

    .line 12
    nop

    .line 21
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    .line 22
    nop

    .line 23
    nop

    .line 21
    const-string v7, "https://mega.nz/file/I05HEBjD#SHxBdf-7g__yoU6Kvchi2Ez0O-xaivkLCTh-YjGc9l0"

    const-string v8, "Kingdom Hearts - Chain of Memories (USA).gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "kingdom_hearts_chain_of_memories"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v5, 0x6

    aput-object v1, v0, v5

    .line 12
    nop

    .line 25
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/IxATiCYJ#pEBtnXiDiHTLpg94aj-HUb-N1EunwwkO85bbjx0nmg4"

    const-string v8, "Mega Man Battle Network (USA).gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "mega_man_battle_network"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v5, 0x7

    aput-object v1, v0, v5

    .line 12
    nop

    .line 26
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    .line 27
    nop

    .line 28
    nop

    .line 26
    const-string v7, "https://mega.nz/file/RwJh3CjS#jX-Y4wBAwgERfPnAG-KYLJeJPvmOtzwM61OC7lMGSIY"

    const-string v8, "Metroid Fusion (USA).gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "metroid_fusion"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x8

    aput-object v1, v0, v5

    .line 12
    nop

    .line 30
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/lgI3zKKJ#fY4TAhemhRvEro4AVacnD3BsC2ezVAWnz1txTv0PsdE"

    const-string v8, "elite-redux-v2.65-beta2.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_elite_redux"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x9

    aput-object v1, v0, v5

    .line 12
    nop

    .line 31
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/ooQiXAbB#NZr55IAqaaFECjQJPJErc8yqg830QRP8KB-TxqXOTao"

    const-string v8, "elysium-a-v2.5.0.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_elysium_part_a"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0xa

    aput-object v1, v0, v5

    .line 12
    nop

    .line 32
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/QgQDiCQB#rV0XeaWrRTVV0E6sWXBDBicIL1lA1eJan9iF0VcSVMQ"

    const-string v8, "elysium-b-v2.5.0.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_elysium_part_b"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0xb

    aput-object v1, v0, v5

    .line 12
    nop

    .line 33
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/M9Y3jRTD#awfuelVLLrfsTrtwPTeirOwJ5Qty0qHBs8w61n9ieoY"

    const-string v8, "Emerald Rogue (v2.2.1-EX).gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_emerald_rogue"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0xc

    aput-object v1, v0, v5

    .line 12
    nop

    .line 34
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/FkBWGIIS#n1LT8QWrIMax16kmLs9L0NxYVrbdHSPkdZRGMcB7PBQ"

    const-string v8, "evolved.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_evolved"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0xd

    aput-object v1, v0, v5

    .line 12
    nop

    .line 35
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/IsYXhJKC#1xXgS1FFDR3gVb8S8BnwNzp8g8Ks1s6C3dIqUkdJLC0"

    const-string v8, "Hearth v0.1.22.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_hearth"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0xe

    aput-object v1, v0, v5

    .line 12
    nop

    .line 36
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/B8ZAnTbb#mgdfPSCKo9OeMJ2ZpJYEguF3pjn5rcTFMu6vQpmojx4"

    const-string v8, "HLW v0.3.19.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_hlw"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0xf

    aput-object v1, v0, v5

    .line 12
    nop

    .line 37
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/FxRVFKAT#JNmTBBy-Sb0ehW0vEBeJP2v-w7K9iT-qp47HPV_51T0"

    const-string v8, "odyssey v4.1.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_odyssey"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x10

    aput-object v1, v0, v5

    .line 12
    nop

    .line 38
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/wxoXwKyB#iKP0QosZWaHw0C_Nd74mrUddq138n8MsRCQxuwIVEoM"

    const-string v8, "odyssey-II-demo 0.1.2.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_odyssey_ii_demo"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x11

    aput-object v1, v0, v5

    .line 12
    nop

    .line 39
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/Ys4xTTIS#Q18IWmnUg8cgkecAkkwO6B6wpv8V4ub7_dLMtgIcfco"

    const-string v8, "lazarus-v2.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_lazarus"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x12

    aput-object v1, v0, v5

    .line 12
    nop

    .line 40
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/l4QECAiC#8iYKH3GfX0H8edltcydJ4wRZVzHSMuhpjTTPJCr8qEs"

    const-string v8, "palimpsest_version_1_2.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_palimpsest"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x13

    aput-object v1, v0, v5

    .line 12
    nop

    .line 41
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    .line 42
    nop

    .line 43
    nop

    .line 41
    const-string v7, "https://mega.nz/file/ct5WySRD#1JeBSMV_hWmPeOqPX_9eWezgnuYkOyY5vTFyCugT_ow"

    const-string v8, "Pokemon Wishes of Tomorrow.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_wishes_of_tomorrow"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x14

    aput-object v1, v0, v5

    .line 12
    nop

    .line 45
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    .line 46
    nop

    .line 47
    nop

    .line 45
    const-string v7, "https://mega.nz/file/wsYWTA4J#TcFxV9PM6_qQ9AMHlL1yuku5pITqA3fjBPi1Dq8lCC0"

    const-string v8, "azul_agua_beta1.4ml.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_water_blue"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x15

    aput-object v1, v0, v5

    .line 12
    nop

    .line 49
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/tlpgAb7Q#4JoqM1HlpLsMKBjPgDpKNmv5fzeDSXw3z9Ge6V3j2kM"

    const-string v8, "Pokemon Crown (Beta 1 v9).gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_crown"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x16

    aput-object v1, v0, v5

    .line 12
    nop

    .line 50
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/olQilDoS#CIUu5dvUrEbcRqZSS5ijqRxBH0jpbq-pL9O8CdfhEVI"

    const-string v8, "Pokemon Dreamstone Mysteries.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_dreamstone_mysteries"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x17

    aput-object v1, v0, v5

    .line 12
    nop

    .line 51
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/N0QHXbzL#VsmgFW5qi2FaTMwHKSkyINrMAl7tC-IBbdocDclv38s"

    const-string v8, "Pokemon Unbound (v2.1.1.1).gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_unbound"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x18

    aput-object v1, v0, v5

    .line 12
    nop

    .line 52
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/otJ0mazS#tcKY_I-ODvk5tdh_4GVsBoxJayQzSSnW1uBIlnFHGWM"

    const-string v8, "Pokemon_Gaia_v3.2.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_gaia"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x19

    aput-object v1, v0, v5

    .line 12
    nop

    .line 53
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/MpoAUSjZ#IGESmBvmrvMxYuKJMdetGVEhOfxKxgoT74KeJjXnX2I"

    const-string v8, "Pokemon Glazed.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_glazed"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x1a

    aput-object v1, v0, v5

    .line 12
    nop

    .line 54
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/pwRFFZYB#g5UgMPFeiJRWnVWHpy6zicbmH1f66KSOm33kw1LOTmI"

    const-string v8, "radicalred 4.1.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_radical_red"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x1b

    aput-object v1, v0, v5

    .line 12
    nop

    .line 55
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v7, "https://mega.nz/file/gtYBRZrY#nCn2PEbyXHV3-PModDzvBF4Fx-E3yAYKDdpi7Wyu5xU"

    const-string v8, "seaglass v3.0.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_emerald_seaglass"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x1c

    aput-object v1, v0, v5

    .line 12
    nop

    .line 56
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    .line 57
    nop

    .line 58
    nop

    .line 56
    const-string v7, "https://mega.nz/file/544yxY5K#tXhFxPw3NPv7MGuxkhnquTAmcEIIqJoNrY6Mc92RigE"

    const-string v8, "Hyper-Emerald-v5.7-EN-QoL-v1.2.gba"

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v5, "pokemon_hyper_emerald"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x1d

    aput-object v1, v0, v5

    .line 12
    nop

    .line 60
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    .line 61
    nop

    .line 62
    nop

    .line 64
    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "Pokemon-SoulGold-v1.1.gba"

    aput-object v5, v4, v2

    .line 65
    const-string v2, "Pokemon-SoulGold-v1.1.4.gba"

    aput-object v2, v4, v3

    .line 64
    nop

    .line 63
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 60
    const-string v3, "https://mega.nz/file/Q85xjKDT#Bz-a5iKVcVsc6Mx_4OtRoSeoY40vEpab5SC6fqugwVM"

    const-string v4, "Pokemon-SoulGold-v1.4.gba"

    invoke-direct {v1, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    const-string v2, "pokemon_soulgold"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x1e

    aput-object v1, v0, v2

    .line 12
    nop

    .line 68
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const/4 v7, 0x4

    const/4 v8, 0x0

    const-string v4, "https://mega.nz/file/8x5wjI4Q#ceW5lj2uaF-EM7L5LtRfnKyCKNjljGMFkkEPGVQw1yM"

    const-string v5, "Sup.Mrmn (v1.5.1-Anniversary).gba"

    const/4 v6, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v2, "mariomon"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x1f

    aput-object v1, v0, v2

    .line 12
    nop

    .line 69
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v4, "https://mega.nz/file/Eo5gwIDD#AJ9JPZ7Dh-2p2LAr4U15pIKCb0Kw3eBW6V4hndw-1YE"

    const-string v5, "crysawakening v1.2.8.gbc"

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v2, "pokemon_crystal_awakening"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x20

    aput-object v1, v0, v2

    .line 12
    nop

    .line 70
    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    const-string v4, "https://mega.nz/file/ttYyCQCJ#rkVDz5RISRD5-V1MOMekxp8LyTUCLMOUdpAya8DYPew"

    const-string v5, "Legend of Zelda, The - The Minish Cap (USA).gba"

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v2, "zelda_minish_cap"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x21

    aput-object v1, v0, v2

    .line 12
    nop

    .line 11

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/B4g0TCRb#oUF5xK4dC02KBQ4hBcQFhiGYUo85lE2VX9Em76WWo48"
    const-string v8, "Castlevania - Aria of Sorrow (USA).gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "castlevania_aria_of_sorrow"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x22
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/EoggEQbI#X14KYaQ6vSsraAT5ykCuBPIL6drVpn39EmxHYbzqINQ"
    const-string v8, "Castlevania - Harmony of Dissonance (USA).gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "castlevania_harmony_of_dissonance"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x23
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/clJznQxD#hlOc4Sndc0wM8mmdubmRbUEcmXM6r37FNsL1GRVTfgw"
    const-string v8, "Classic NES Series - Metroid.gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "metroid_classic_nes"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x24
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/pspDGTrK#VjmBwvTeumAB4-tvVQo_bmOwCco4cMAxnp3Ji8ETDEg"
    const-string v8, "Metroid - Zero Mission.gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "metroid_zero_mission"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x25
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/FhwnHSyT#eeU9GDmqj9nevKHF1hdgBQCOtIvGW7vg4v0HpPslLtw"
    const-string v8, "Golden Sun.gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "golden_sun"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x26
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/l9ogkRQB#2wgrXCHBv3g07Cdwlc18Rg6CAIX7vnlo6lN5BIX79Jk"
    const-string v8, "Breath of Fire - Dragon Quarter (USA).chd"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "breath_of_fire_dragon_quarter"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x27
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/h1IHyDib#m1WPt1UEzE_oCxiSbiFve4vElhc6DqSMrtPOdMtFHfk"
    const-string v8, "Pokemon Sunset (1.0.5).gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "pokemon_sunset_edition"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x28
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/woAH1QAD#EKVnw-WpoPtDekxplF3q2vZPmLGPUctaRlKr8V36NU4"
    const-string v8, "Megaman - Battle Network 2 (USA) [T-En by Vgperson v1.01] [Relocalized].gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "mega_man_battle_network_2"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x29
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/B55DkYhD#TIhr54o5FTuTn9VZJ_5r3QcjIeof9Qo2ua4KHe052vA"
    const-string v8, "Megaman Battle Network 3 - Blue Version (U).gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "mega_man_battle_network_3_blue"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x2a
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/s8pWTKCZ#veG3-AkzHlE06mB7rNITId3AtHVxZbpadoBahdPO8Kw"
    const-string v8, "Megaman Battle Network 4 - Red Sun (U).gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "mega_man_battle_network_4_red_sun"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x2b
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/8gh30C5L#Ud43fCebyGr1t-zbCkGYiroF1nL2fxLTZWDUPzasCVo"
    const-string v8, "Mega Man Battle Network 5 - Team Colonel (USA).gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "mega_man_battle_network_5_team_colonel"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x2c
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/ZwpBCLqC#4g_pDyOfZRj1KLulHzX2Ac0zZuLVBhgXD2Spd6mv0Zw"
    const-string v8, "Megaman Battle Network 6 - Cybeast Gregar (U).gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "mega_man_battle_network_6_cybeast_gregar"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x2d
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/85IxiBAA#IeBVhjsvcfihrV8GSOLn0eli_wlFMmbuGDXTwGIypvU"
    const-string v8, "Super Mario Bros. Deluxe_v1.1.gbc"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "super_mario_bros_deluxe"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x2e
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/xt4wharK#1Tqy2M0h9c7s_gN0n_ymIhzH2a_nXSQCzjUjxnjtGQU"
    const-string v8, "The Legend of Zelda - Oracle of Seasons.gbc"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "zelda_oracle_of_seasons"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x2f
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/1xZWzQ5J#ZYf9jmuqgYF_A5w7NemwI0A7Vj0cJ6EMq_zX3dnQPlg"
    const-string v8, "The Legend of Zelda - Oracle of Ages.gbc"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "zelda_oracle_of_ages"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x30
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/xoJjwaQT#eHxoPcV9Nhmrjav7q6wJOtieBPEzi65YFE6clHViI5Q"
    const-string v8, "Zelda_ALttP_GBA_Definitive.gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "zelda_a_link_to_the_past_gba"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x31
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/c8AFBDhJ#LISas4RCd_f7z62ivn0Zyxf8c-ej0Y3Lv-JtluVid8Q"
    const-string v8, "Dragon Warrior I & II (USA) (SGB Enhanced).gbc"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "dragon_warrior_i_ii"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x32
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/0toChaqA#u0LtJ3h_2_-ODSOL3aslehJy8qDOpO0gQuCBX7_IiVw"
    const-string v8, "Final Fantasy IV Advance (USA) - Bit Improvement v1.0a.gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "final_fantasy_iv_advance"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x33
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/MphTHI7C#pDT3r6fS9zRgB69Oh2RF0FziOv2M8G13U5wY6PaLPiM"
    const-string v8, "Final Fantasy V Advance (USA) - Ians Balance Hack v1.21 + Treasure Table Fix.gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "final_fantasy_v_advance"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x34
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/9swVyKQL#BtURcpxOIa3aN41oSCLu5jlJ04mgx7_wfYoSAJKZM_s"
    const-string v8, "Dragon Warrior III (USA).gbc"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "dragon_warrior_iii"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x35
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/UtY3BLJI#3hp8bO-As3WZ1-FRY3oDqptWViggWlKOucSlqOPm0vs"
    const-string v8, "Final Fantasy VI Advance (Europe) - Sound Restoration v2.1.gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "final_fantasy_vi_advance"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x36
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/V4xUxKpZ#19Uw63fNatJt2wuSNohYKPE7v1tiWt_OLwEpS5OLtWo"
    const-string v8, "TRE Johto Release April 30, 2025.gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "pokemon_team_rocket_edition_dragonsden"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x37
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/dhwEzYDY#OZykqXlw809PeBNhYtOIAZwmeomo97woaHbRuhCZBxw"
    const-string v8, "Pokemon Version Eclat Pourpre V-2-0-1.gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "pokemon_eclat_pourpre"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x38
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/MgZQ0DAR#LxMn_vQyNQVi8zQX9j1SlCyrw_Bmgjh1jnwBXrf3fp8"
    const-string v8, "Final Fantasy I & II - Dawn of Souls (USA) - Mod of Balance 2.2 Enhanced.gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "final_fantasy_i_ii_dawn_of_souls_mob22"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x39
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/MkYC3RaI#gkuOsUaS5z9TsdX6686zN14ErrvBNsS8MlrPdQpGkRs"
    const-string v8, "Pokemon Heart & Soul v2.0.4.gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "pokemon_heart_and_soul"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x3a
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/twZT3DSb#jzsiNbMt04yGjGjGYGLtooTtJGCyxvKgQ4FWReWVhqA"
    const-string v8, "Dragonball Z - Buu's Fury.GBA"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "dragon_ball_z_buus_fury"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x3b
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/49ZBTR6D#LqI93XFvclzrlQVMSSZBHA32_yXocHUi8fnJoqOdHWg"
    const-string v8, "Dragon Ball Z - The Legacy of Goku II (USA).gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "dragon_ball_z_legacy_of_goku_ii"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x3c
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/lspXDaDJ#xW177bMcWeHiTTcUqEGLOkfXV6zpowxifhXzx4mtlmU"
    const-string v8, "Breath of Fire II - Fresh Fire + Sound (Europe).gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "breath_of_fire_ii_gba"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x3d
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/0pJjnQBZ#GaqwruAOs5lRufuZhNmVBKNQcJy_Jz-8CN9m5WvHlgM"
    const-string v8, "Breath of Fire (USA).gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "breath_of_fire_gba"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x3e
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/cxInHRAY#WV_1I0A7otQc7bb2_abf2XXSUQlgiMRAnwFEmKMtESE"
    const-string v8, "Final Fantasy III (Japan) (En) (v1.3) (Chaos Rush).nes"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "final_fantasy_iii_nes"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x3f
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/QxJwHa6K#BtlnIzlXorqIMjIRN6kCnJKHxCkzgx9b7KxRqv7zNz8"
    const-string v8, "monomyth_v1_0.gba"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "pokemon_monomyth"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x40
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/A5wHUZKR#p1WH-utXIXsvL_v-O9NLIrYDSttmBb3VLL3GRsw2vZk"
    const-string v8, "Dragon Quest IV (English v1.3).chd"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "dragon_quest_iv"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x41
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/88YxiZLK#RIqri_yAdw9gw1IfuJNKeskUNRQTKUb0uX15EX_Bm-0"
    const-string v8, "Bard's Tale, The (USA).nes"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "bards_tale_nes"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x42
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/Y05yVS4Y#fk24S81Vam1brz0BqpPS8POdqNaGFK1WdGlqy2dxrMU"
    const-string v8, "Might & Magic - Secret of the Inner Sanctum (USA).nes"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "might_and_magic_nes"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x43
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/90oRVYqL#NcZNVHCys-MKzDMwfxjJkIfgJ2hzALROS6E6f0xjrtk"
    const-string v8, "Wizardry - Proving Grounds of the Mad Overlord (USA).nes"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "wizardry_proving_grounds_nes"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x44
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/h4pBhAAI#1ZLA4dVdzMGs1Lf7yXwT5SJ3d0Nj1dWu8JT4Bggop0Y"
    const-string v8, "Wizardry - Knight of Diamonds - The Second Scenario (USA).nes"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "wizardry_knight_of_diamonds_nes"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x45
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/0t4mCZqb#DqskI6FbL8tzvBOFAJjn2TGGrMJE50N_o2dfP8ulOsA"
    const-string v8, "Wizardry III - Legacy of Llylgamyn (Japan) [T-En by MrRichard999 v1.1].nes"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "wizardry_legacy_of_llylgamyn_nes"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x46
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/ZpBnmIDS#1U-iI9f93L-TUc_J3ZZpQbY1BTvWaEe2xyRMSj3ocFM"
    const-string v8, "Swords and Serpents (USA).nes"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "swords_and_serpents_nes"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x47
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/AoYVkLhb#M_HYDT35Gel3imv4a4ArxUA3mCu1V_MBJxXSzIT6dj8"
    const-string v8, "AD&D Pool of Radiance (U).nes"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "pool_of_radiance_nes"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x48
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/lkIDVa6R#b-PGoQ_EUPFjSmzlwmGoedCOdKZnNdv8R3L7TE00tFA"
    const-string v8, "Jak and Daxter - The Precursor Legacy (USA) (RA Debug Patch).chd"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "jak_precursor_legacy_ps2"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x49
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/1thW0SrL#fLPjJzlSXHgsSjIzLWjV4r4FXkDmTRSGk-6Qj-dZ7es"
    const-string v8, "Jak 3 (USA) (RA Debug Patch).chd"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "jak_3_ps2"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x4a
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/FwxBQIaB#dHUYHr_YdZ8qdBgUq4XMmf3CAGKF2uutVEyVK7gpRvw"
    const-string v8, "Jak and Daxter - The Lost Frontier (USA).chd"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "jak_lost_frontier_ps2"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x4b
    aput-object v1, v0, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    const-string v7, "https://mega.nz/file/F55mkBSD#bmnOiVd-7SXLKKITAvUcrfSEtT7pBbR-KGw5dBxuXiI"
    const-string v8, "Jak II (USA) (v1.00) (RA Debug Patch).chd"
    const/4 v9, 0x0
    const/4 v10, 0x4
    const/4 v11, 0x0
    move-object v6, v1
    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    const-string v5, "jak_ii_ps2"
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v1
    const/16 v5, 0x4c
    aput-object v1, v0, v5

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog;->entries:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final entry(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;
    .locals 1
    .param p1, "gameId"    # Ljava/lang/String;

    const-string v0, "gameId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    sget-object v0, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog;->entries:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    return-object v0
.end method
