.class public final Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;
.super Ljava/lang/Object;
.source "BardsTaleBattle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;
    }
.end annotation


# static fields
.field public static final NAMES:[Ljava/lang/String;


# instance fields
.field public final groups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 87

    .line 5
    const-string v85, "Crystal Golem"

    const-string v86, "Mangar"

    const-string v0, "Kobold"

    const-string v1, "Kobold"

    const-string v2, "Goblin"

    const-string v3, "Hobgoblin"

    const-string v4, "Orc"

    const-string v5, "Orc Leader"

    const-string v6, "Troll"

    const-string v7, "Spider"

    const-string v8, "Black Widow"

    const-string v9, "Tarantula"

    const-string v10, "Thief"

    const-string v11, "DarkFighter"

    const-string v12, "Dark Hunter"

    const-string v13, "Berserker"

    const-string v14, "LivingArmor"

    const-string v15, "MangarGuard"

    const-string v16, "Dark Knight"

    const-string v17, "Ninja"

    const-string v18, "Conjurer"

    const-string v19, "Sorcerer"

    const-string v20, "Wizard"

    const-string v21, "H Sorcerer"

    const-string v22, "High Wizard"

    const-string v23, "Arcmage"

    const-string v24, "Dark Sword"

    const-string v25, "Wind Wolf"

    const-string v26, "Warrior"

    const-string v27, "Wind Ogre"

    const-string v28, "Wind Giant"

    const-string v29, "Dragon"

    const-string v30, "Skeleton"

    const-string v31, "Zombie"

    const-string v32, "Ghoul"

    const-string v33, "Vampire"

    const-string v34, "VampireLord"

    const-string v35, "Lich"

    const-string v36, "Mad Dog"

    const-string v37, "Giant Rat"

    const-string v38, "Wolf"

    const-string v39, "Werewolf"

    const-string v40, "Jackalwere"

    const-string v41, "Hound"

    const-string v42, "Ogre"

    const-string v43, "Stone Giant"

    const-string v44, "Ogre Mage"

    const-string v45, "Ice Giant"

    const-string v46, "Ogre Lord"

    const-string v47, "War Giant"

    const-string v48, "Golem"

    const-string v49, "Cloud Giant"

    const-string v50, "Fire Giant"

    const-string v51, "Doppler"

    const-string v52, "Doppler"

    const-string v53, "Mimic"

    const-string v54, "BrassDragon"

    const-string v55, "Grey Dragon"

    const-string v56, "WhiteDragon"

    const-string v57, "Red Dragon"

    const-string v58, "BlackDragon"

    const-string v59, "Seeker"

    const-string v60, "Seeker"

    const-string v61, "Eye Spy"

    const-string v62, "Evil Eye"

    const-string v63, "Spirit Sucker"

    const-string v64, "Beholder"

    const-string v65, "Xorn"

    const-string v66, "Xorn"

    const-string v67, "LesserDemon"

    const-string v68, "Demon"

    const-string v69, "Great Demon"

    const-string v70, "Demon Lord"

    const-string v71, "Demon Lord"

    const-string v72, "Wight"

    const-string v73, "Phantom"

    const-string v74, "Ghost"

    const-string v75, "Slime"

    const-string v76, "Old Man"

    const-string v77, "Old Man"

    const-string v78, "Old Man"

    const-string v79, "Old Man"

    const-string v80, "Mongo"

    const-string v81, "Aildrek"

    const-string v82, "Aildrek"

    const-string v83, "Aildrek"

    const-string v84, "Mad Spirit"

    filled-new-array/range {v0 .. v86}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;->NAMES:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;",
            ">;)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;->groups:Ljava/util/List;

    return-void
.end method

.method static decode([B[B)Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;
    .locals 11

    .line 14
    const/4 v0, 0x0

    if-eqz p0, :cond_6

    array-length v1, p0

    const/4 v2, 0x6

    if-ne v1, v2, :cond_6

    if-eqz p1, :cond_6

    array-length v1, p1

    const/16 v2, 0x3c

    if-eq v1, v2, :cond_0

    goto :goto_4

    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 15
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x3

    if-ge v3, v4, :cond_5

    aget-byte v4, p0, v3

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v5, v3, 0x3

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    if-nez v4, :cond_1

    if-nez v5, :cond_1

    goto :goto_2

    :cond_1
    const/4 v6, 0x1

    if-lt v4, v6, :cond_4

    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;->NAMES:[Ljava/lang/String;

    array-length v7, v7

    if-ge v4, v7, :cond_4

    if-lt v5, v6, :cond_4

    const/16 v7, 0xa

    if-le v5, v7, :cond_2

    goto :goto_3

    :cond_2
    new-array v7, v5, [I

    move v8, v2

    :goto_1
    if-ge v8, v5, :cond_3

    mul-int/lit8 v9, v3, 0x14

    mul-int/lit8 v10, v8, 0x2

    add-int/2addr v9, v10

    aget-byte v10, p1, v9

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x8

    add-int/2addr v9, v6

    aget-byte v9, p1, v9

    and-int/lit16 v9, v9, 0xff

    or-int/2addr v9, v10

    aput v9, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_3
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;

    invoke-direct {v5, v3, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;-><init>(II[I)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    :goto_3
    return-object v0

    .line 16
    :cond_5
    new-instance p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;-><init>(Ljava/util/List;)V

    return-object p0

    .line 14
    :cond_6
    :goto_4
    return-object v0
.end method


# virtual methods
.method public describe()Ljava/lang/String;
    .locals 7

    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;->groups:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;->hp:[I

    array-length v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\nHP"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;->hp:[I

    array-length v3, v2

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_0

    aget v5, v2, v4

    const/16 v6, 0x20

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
