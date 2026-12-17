.class public final Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;
.super Ljava/lang/Object;
.source "MightMagicBattle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;
    }
.end annotation


# static fields
.field public static final NAMES:[Ljava/lang/String;


# instance fields
.field public final enemies:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;",
            ">;"
        }
    .end annotation
.end field

.field public final firstVisible:I

.field public final foodThreshold:I

.field public final mode:I


# direct methods
.method static constructor <clinit>()V
    .locals 196

    .line 5
    const-string v194, "OKRIM"

    const-string v195, "SHELTEM"

    const-string v0, "FLESH EATER"

    const-string v1, "BATTLE RAT"

    const-string v2, "SLITHER BEAST"

    const-string v3, "GNOME"

    const-string v4, "GOBLIN"

    const-string v5, "GREMLIN"

    const-string v6, "GUARDSMAN"

    const-string v7, "KOBOLD"

    const-string v8, "MUTANT LARVA"

    const-string v9, "ORC"

    const-string v10, "POLTERGEIST"

    const-string v11, "RABID JACKAL"

    const-string v12, "SKELETON"

    const-string v13, "SNAKE"

    const-string v14, "SPRITE"

    const-string v15, "VAMPIRE BAT"

    const-string v16, "MINOR DEMON"

    const-string v17, "DEMON DOG"

    const-string v18, "DUNG BEETLE"

    const-string v19, "FIRE ANT"

    const-string v20, "GHOUL"

    const-string v21, "GNOLL"

    const-string v22, "HAG"

    const-string v23, "LOCUST PLAGUE"

    const-string v24, "ORC LEADER"

    const-string v25, "RABID LEPER"

    const-string v26, "ROTTING CORPSE"

    const-string v27, "SAVAGE SHREW"

    const-string v28, "MANGORADRA"

    const-string v29, "THIEF"

    const-string v30, "TROGLODYTE"

    const-string v31, "ZOMBIE"

    const-string v32, "ACIDIC BLOB"

    const-string v33, "CENTAUR"

    const-string v34, "CLERIC"

    const-string v35, "MINOR INCUBUS"

    const-string v36, "FIRE BEETLE"

    const-string v37, "GARGOYLE"

    const-string v38, "GARGANTU ANT"

    const-string v39, "DINOLIZARD"

    const-string v40, "GIANT SPIDER"

    const-string v41, "HARPY"

    const-string v42, "HIPPOGRIFF"

    const-string v43, "KILLER BEES"

    const-string v44, "PEGASUS"

    const-string v45, "SHADOW BEAST"

    const-string v46, "WILD BOAR"

    const-string v47, "WOLVERINE"

    const-string v48, "CAVE MAN"

    const-string v49, "CARYATID GUARD"

    const-string v50, "COCKATRICE"

    const-string v51, "CYCLOPS"

    const-string v52, "DRUID"

    const-string v53, "RHINO BEETLE"

    const-string v54, "CENTIPEDE"

    const-string v55, "MAGICIAN"

    const-string v56, "MILITIAMAN"

    const-string v57, "ORC"

    const-string v58, "CHIEFTAIN OGRE"

    const-string v59, "SATYR"

    const-string v60, "SWARMING WASPS"

    const-string v61, "UNICORN"

    const-string v62, "WEREWOLF"

    const-string v63, "WIGHT"

    const-string v64, "CAVE MAN CHIEF"

    const-string v65, "BASILISK"

    const-string v66, "CELESTIAL STAG"

    const-string v67, "DUST DEMON"

    const-string v68, "GIANT SCORPION"

    const-string v69, "5 HEADED HYDRA"

    const-string v70, "WARRIOR CAT"

    const-string v71, "MINOTAUR"

    const-string v72, "OGRE CHIEF"

    const-string v73, "PANTHRO MIST"

    const-string v74, "PHANTOM"

    const-string v75, "SWORDSMAN"

    const-string v76, "TROLL"

    const-string v77, "WOOD GOLEM"

    const-string v78, "WRAITH"

    const-string v79, "YETI"

    const-string v80, "DEADLY SPORES"

    const-string v81, "ENCHANTRESS"

    const-string v82, "FIRE LIZARD"

    const-string v83, "GIANT SLOTH"

    const-string v84, "GRIFFIN"

    const-string v85, "PYRO HYDRA"

    const-string v86, "MONONOKE"

    const-string v87, "MANTICORE"

    const-string v88, "MEDUSA"

    const-string v89, "RAKSHASHA"

    const-string v90, "STONE GOLEM"

    const-string v91, "CAVE TROLL"

    const-string v92, "HILL TROLL"

    const-string v93, "WARLOCK"

    const-string v94, "WEREBEAR"

    const-string v95, "WICKED WITCH"

    const-string v96, "ASSASSIN"

    const-string v97, "BANSHEE"

    const-string v98, "CAVE GIANT"

    const-string v99, "CHIMERA"

    const-string v100, "AIR ELEMENTAL"

    const-string v101, "EXECUTIONER"

    const-string v102, "GORGON"

    const-string v103, "LESSER DEMON"

    const-string v104, "LESSER INCUBUS"

    const-string v105, "MUMMY"

    const-string v106, "NECROMANCER"

    const-string v107, "SPECTER"

    const-string v108, "WHITE WOLF"

    const-string v109, "WYVERN"

    const-string v110, "GREEN DRAGON"

    const-string v111, "BLUE DRAGON"

    const-string v112, "EVIL EYE"

    const-string v113, "EARTHELEMENTAL"

    const-string v114, "GHOST"

    const-string v115, "FROST GIANT"

    const-string v116, "STONE GIANT"

    const-string v117, "8 HEADED HYDRA"

    const-string v118, "LAVA BEAST"

    const-string v119, "MANTIS WARRIOR"

    const-string v120, "NAGA"

    const-string v121, "DINOBEETLE"

    const-string v122, "SPHINX"

    const-string v123, "VAMPIRE"

    const-string v124, "WARRIOR"

    const-string v125, "WIZARD"

    const-string v126, "WHITE DRAGON"

    const-string v127, "GRAY DRAGON"

    const-string v128, "ARCH DRUID"

    const-string v129, "CHAOTIC KNIGHT"

    const-string v130, "GREATER DEMON"

    const-string v131, "GREAT INCUBUS"

    const-string v132, "FIRE ELEMENTAL"

    const-string v133, "GUARDIAN"

    const-string v134, "STORM GIANT"

    const-string v135, "12HEADED HYDRA"

    const-string v136, "INVISIBLE EYES"

    const-string v137, "MAGE"

    const-string v138, "MASTER THIEF"

    const-string v139, "STEEL GOLEM"

    const-string v140, "MUMMY"

    const-string v141, "BLACK DRAGON"

    const-string v142, "RED DRAGON"

    const-string v143, "XX!XX!XX!XX"

    const-string v144, "BLACK KNIGHT"

    const-string v145, "DEMON LORD"

    const-string v146, "ARCH INCUBUS"

    const-string v147, "GOLD DRAGON"

    const-string v148, "SILVER DRAGON"

    const-string v149, "DIAMOND GOLEM"

    const-string v150, "16HEADED HYDRA"

    const-string v151, "HIGH CLERIC"

    const-string v152, "KIRIN"

    const-string v153, "LICH"

    const-string v154, "ARCH MAGE"

    const-string v155, "MASTER ARCHER"

    const-string v156, "PHOENIX"

    const-string v157, "ROC"

    const-string v158, "SAND WORM"

    const-string v159, "TITAN"

    const-string v160, "ALGAE BEAST"

    const-string v161, "WATER RAT"

    const-string v162, "LAMPREY"

    const-string v163, "GIANT LEECH"

    const-string v164, "CROCODILE"

    const-string v165, "GIANT CRAB"

    const-string v166, "BARRACUDA"

    const-string v167, "GIANT SQUID"

    const-string v168, "ELECTRIC EEL"

    const-string v169, "SEA HAG"

    const-string v170, "HIPPOCAMPUS"

    const-string v171, "SHARK"

    const-string v172, "SIREN"

    const-string v173, "WATERELEMENTAL"

    const-string v174, "SEA SERPENT"

    const-string v175, "SEA DRAGON"

    const-string v176, "SCORPION"

    const-string v177, "DARK RIDER"

    const-string v178, "WINGED BEAST"

    const-string v179, "SEA BEAST"

    const-string v180, "DEMON KING"

    const-string v181, "SUCCUBUS QUEEN"

    const-string v182, "TYRANNOSAURUS"

    const-string v183, "ALIEN"

    const-string v184, "NATIVES"

    const-string v185, "VOLCANO GIANT"

    const-string v186, "PAUL PEAD"

    const-string v187, "PIRATE"

    const-string v188, "PIRATE CAPTAIN"

    const-string v189, "GRAY MINOTAUR"

    const-string v190, "LORD ARCHER"

    const-string v191, "BRONTASAURUS"

    const-string v192, "STEGOSAURUS"

    const-string v193, "KILLER CADAVER"

    filled-new-array/range {v0 .. v195}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->NAMES:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Ljava/util/List;III)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;",
            ">;III)V"
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-ltz p4, :cond_0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge p4, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p4, 0x0

    :goto_0
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->firstVisible:I

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->enemies:Ljava/util/List;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->mode:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->foodThreshold:I

    return-void
.end method

.method static decode(I[B[BII)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;
    .locals 10

    .line 17
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->isBattle(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    if-eqz p1, :cond_6

    array-length v0, p1

    const/16 v2, 0x1f

    if-ne v0, v2, :cond_6

    if-eqz p2, :cond_6

    array-length v0, p2

    const/16 v2, 0x30

    if-eq v0, v2, :cond_0

    goto :goto_3

    .line 18
    :cond_0
    const/4 v0, 0x0

    aget-byte v2, p1, v0

    and-int/lit16 v2, v2, 0xff

    const/4 v3, 0x1

    if-lt v2, v3, :cond_5

    const/16 v4, 0xf

    if-le v2, v4, :cond_1

    goto :goto_2

    :cond_1
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 19
    nop

    :goto_0
    if-ge v0, v2, :cond_4

    add-int/lit8 v5, v0, 0x1

    aget-byte v6, p1, v5

    and-int/lit16 v6, v6, 0xff

    add-int/lit8 v7, v0, 0x10

    aget-byte v7, p1, v7

    and-int/lit16 v7, v7, 0xff

    add-int/lit8 v8, v6, -0x1

    const/16 v9, 0x10

    mul-int/2addr v8, v9

    add-int/2addr v8, v7

    sub-int/2addr v8, v3

    if-lt v6, v3, :cond_3

    if-lt v7, v3, :cond_3

    if-gt v7, v9, :cond_3

    if-ltz v8, :cond_3

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->NAMES:[Ljava/lang/String;

    array-length v6, v6

    if-lt v8, v6, :cond_2

    goto :goto_1

    :cond_2
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;

    aget-byte v7, p2, v0

    and-int/lit16 v7, v7, 0xff

    add-int/lit8 v0, v0, 0x20

    aget-byte v0, p2, v0

    and-int/lit16 v0, v0, 0xff

    invoke-direct {v6, v8, v7, v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;-><init>(III)V

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v0, v5

    goto :goto_0

    :cond_3
    :goto_1
    return-object v1

    .line 20
    :cond_4
    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;

    invoke-direct {p1, v4, p0, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;-><init>(Ljava/util/List;III)V

    return-object p1

    .line 18
    :cond_5
    :goto_2
    return-object v1

    .line 17
    :cond_6
    :goto_3
    return-object v1
.end method

.method public static isBattle(I)Z
    .locals 1

    .line 14
    const/16 v0, 0x40

    if-eq p0, v0, :cond_1

    const/16 v0, 0x41

    if-eq p0, v0, :cond_1

    const/16 v0, 0x42

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static shouldPresent(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z
    .locals 0

    .line 15
    if-eqz p1, :cond_0

    iget-object p0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public bribe(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Ljava/lang/String;
    .locals 3

    .line 25
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->mode:I

    const/16 v1, 0x42

    if-ne v0, v1, :cond_0

    const-string v0, "Bribe is a pre-combat option. Combat has started.\n\n"

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->mode:I

    const/16 v1, 0x41

    if-ne v0, v1, :cond_1

    const-string v0, "This forced encounter skips the bribe menu.\n\n"

    goto :goto_0

    :cond_1
    const-string v0, "Available before choosing Attack.\n\n"

    .line 26
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BRIBE\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Gems: guaranteed if your first character has gems.\nGold: roll 1 or 2; succeeds on 1.\nFood: roll 1 to 100; must be below "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->foodThreshold:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " in this area.\n\nA successful offer takes ALL of that resource from EVERY party member. Failed or cancelled offers do not spend it.\n\nFirst character: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x21

    const/4 v2, 0x2

    invoke-virtual {p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->resource(II)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " gems, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x29

    const/4 v2, 0x3

    invoke-virtual {p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->resource(II)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " gold, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x2f

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->resource(II)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " food."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public describe()Ljava/lang/String;
    .locals 6

    .line 23
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LIVE ENCOUNTER "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->firstVisible:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->enemies:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->enemies:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ". "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "   HP "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->hp:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->condition()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "   "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public visibleEnemies()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;",
            ">;"
        }
    .end annotation

    .line 22
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->enemies:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->firstVisible:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->enemies:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->firstVisible:I

    add-int/lit8 v3, v3, 0x6

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-interface {v0, v1, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
