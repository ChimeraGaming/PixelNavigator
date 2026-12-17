.class public final enum Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;
.super Ljava/lang/Enum;
.source "GbaEncounterSurfaceReader.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\n\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B!\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rj\u0002\u0008\u000ej\u0002\u0008\u000f\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;",
        "",
        "attributesPointerOffset",
        "",
        "attributeStride",
        "behaviorMask",
        "",
        "<init>",
        "(Ljava/lang/String;IJJI)V",
        "getAttributesPointerOffset",
        "()J",
        "getAttributeStride",
        "getBehaviorMask",
        "()I",
        "FIRE_RED",
        "EMERALD",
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
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

.field public static final enum EMERALD:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

.field public static final enum FIRE_RED:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;


# instance fields
.field private final attributeStride:J

.field private final attributesPointerOffset:J

.field private final behaviorMask:I


# direct methods
.method private static final synthetic $values()[Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;
    .locals 2

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->FIRE_RED:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->EMERALD:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    filled-new-array {v0, v1}, [Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 17

    .line 14
    new-instance v8, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    const-wide/16 v5, 0x4

    const/16 v7, 0x1ff

    const-string v1, "FIRE_RED"

    const/4 v2, 0x0

    const-wide/16 v3, 0x14

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;-><init>(Ljava/lang/String;IJJI)V

    sput-object v8, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->FIRE_RED:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    .line 15
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    const-wide/16 v14, 0x2

    const/16 v16, 0xff

    const-string v10, "EMERALD"

    const/4 v11, 0x1

    const-wide/16 v12, 0x10

    move-object v9, v0

    invoke-direct/range {v9 .. v16}, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;-><init>(Ljava/lang/String;IJJI)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->EMERALD:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->$values()[Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->$VALUES:[Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->$VALUES:[Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IJJI)V
    .locals 0
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .param p3, "attributesPointerOffset"    # J
    .param p5, "attributeStride"    # J
    .param p7, "behaviorMask"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJI)V"
        }
    .end annotation

    .line 9
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 10
    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->attributesPointerOffset:J

    .line 11
    iput-wide p5, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->attributeStride:J

    .line 12
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->behaviorMask:I

    .line 9
    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 16
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;
    .locals 1
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 16
    check-cast v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    return-object v0
.end method

.method public static values()[Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;
    .locals 1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->$VALUES:[Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 16
    check-cast v0, [Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    return-object v0
.end method


# virtual methods
.method public final getAttributeStride()J
    .locals 2

    .line 11
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->attributeStride:J

    return-wide v0
.end method

.method public final getAttributesPointerOffset()J
    .locals 2

    .line 10
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->attributesPointerOffset:J

    return-wide v0
.end method

.method public final getBehaviorMask()I
    .locals 1

    .line 12
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->behaviorMask:I

    return v0
.end method
