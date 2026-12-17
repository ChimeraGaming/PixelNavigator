.class public final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
.super Ljava/lang/Object;
.source "MinishCapMemoryReader.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008F\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u00e5\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\u0005\u0012\u0006\u0010\t\u001a\u00020\u0005\u0012\u0006\u0010\n\u001a\u00020\u0005\u0012\u0006\u0010\u000b\u001a\u00020\u0005\u0012\u0006\u0010\u000c\u001a\u00020\u0005\u0012\u0006\u0010\r\u001a\u00020\u0005\u0012\u0006\u0010\u000e\u001a\u00020\u000f\u0012\u0006\u0010\u0010\u001a\u00020\u000f\u0012\u0006\u0010\u0011\u001a\u00020\u0005\u0012\u0006\u0010\u0012\u001a\u00020\u0005\u0012\u0006\u0010\u0013\u001a\u00020\u0005\u0012\u0006\u0010\u0014\u001a\u00020\u0005\u0012\u0006\u0010\u0015\u001a\u00020\u000f\u0012\u0006\u0010\u0016\u001a\u00020\u0005\u0012\u0006\u0010\u0017\u001a\u00020\u0003\u0012\u0006\u0010\u0018\u001a\u00020\u0005\u0012\u0006\u0010\u0019\u001a\u00020\u0005\u0012\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001b\u0012\u0008\u0008\u0002\u0010\u001c\u001a\u00020\u000f\u0012\u0008\u0008\u0002\u0010\u001d\u001a\u00020\u0005\u0012\n\u0008\u0002\u0010\u001e\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0002\u0010\u001f\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0004\u0008 \u0010!J\t\u0010B\u001a\u00020\u0003H\u00c6\u0003J\t\u0010C\u001a\u00020\u0005H\u00c6\u0003J\t\u0010D\u001a\u00020\u0005H\u00c6\u0003J\t\u0010E\u001a\u00020\u0005H\u00c6\u0003J\t\u0010F\u001a\u00020\u0005H\u00c6\u0003J\t\u0010G\u001a\u00020\u0005H\u00c6\u0003J\t\u0010H\u001a\u00020\u0005H\u00c6\u0003J\t\u0010I\u001a\u00020\u0005H\u00c6\u0003J\t\u0010J\u001a\u00020\u0005H\u00c6\u0003J\t\u0010K\u001a\u00020\u0005H\u00c6\u0003J\t\u0010L\u001a\u00020\u000fH\u00c6\u0003J\t\u0010M\u001a\u00020\u000fH\u00c6\u0003J\t\u0010N\u001a\u00020\u0005H\u00c6\u0003J\t\u0010O\u001a\u00020\u0005H\u00c6\u0003J\t\u0010P\u001a\u00020\u0005H\u00c6\u0003J\t\u0010Q\u001a\u00020\u0005H\u00c6\u0003J\t\u0010R\u001a\u00020\u000fH\u00c6\u0003J\t\u0010S\u001a\u00020\u0005H\u00c6\u0003J\t\u0010T\u001a\u00020\u0003H\u00c6\u0003J\t\u0010U\u001a\u00020\u0005H\u00c6\u0003J\t\u0010V\u001a\u00020\u0005H\u00c6\u0003J\u000b\u0010W\u001a\u0004\u0018\u00010\u001bH\u00c6\u0003J\t\u0010X\u001a\u00020\u000fH\u00c6\u0003J\t\u0010Y\u001a\u00020\u0005H\u00c6\u0003J\u0010\u0010Z\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010?J\u0010\u0010[\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010?J\u0098\u0002\u0010\\\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00052\u0008\u0008\u0002\u0010\t\u001a\u00020\u00052\u0008\u0008\u0002\u0010\n\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00052\u0008\u0008\u0002\u0010\r\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u000f2\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u000f2\u0008\u0008\u0002\u0010\u0011\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0013\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u000f2\u0008\u0008\u0002\u0010\u0016\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0017\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0018\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0019\u001a\u00020\u00052\n\u0008\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0008\u0008\u0002\u0010\u001c\u001a\u00020\u000f2\u0008\u0008\u0002\u0010\u001d\u001a\u00020\u00052\n\u0008\u0002\u0010\u001e\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u001f\u001a\u0004\u0018\u00010\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010]J\u0013\u0010^\u001a\u00020\u000f2\u0008\u0010_\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010`\u001a\u00020\u0005H\u00d6\u0001J\t\u0010a\u001a\u00020bH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010#R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010%R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008&\u0010%R\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\'\u0010%R\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008(\u0010%R\u0011\u0010\t\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008)\u0010%R\u0011\u0010\n\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008*\u0010%R\u0011\u0010\u000b\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008+\u0010%R\u0011\u0010\u000c\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008,\u0010%R\u0011\u0010\r\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008-\u0010%R\u0011\u0010\u000e\u001a\u00020\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008.\u0010/R\u0011\u0010\u0010\u001a\u00020\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00080\u0010/R\u0011\u0010\u0011\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00081\u0010%R\u0011\u0010\u0012\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00082\u0010%R\u0011\u0010\u0013\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00083\u0010%R\u0011\u0010\u0014\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00084\u0010%R\u0011\u0010\u0015\u001a\u00020\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00085\u0010/R\u0011\u0010\u0016\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00086\u0010%R\u0011\u0010\u0017\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00087\u0010#R\u0011\u0010\u0018\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00088\u0010%R\u0011\u0010\u0019\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00089\u0010%R\u0013\u0010\u001a\u001a\u0004\u0018\u00010\u001b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008:\u0010;R\u0011\u0010\u001c\u001a\u00020\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008<\u0010/R\u0011\u0010\u001d\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008=\u0010%R\u0015\u0010\u001e\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\n\n\u0002\u0010@\u001a\u0004\u0008>\u0010?R\u0015\u0010\u001f\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\n\n\u0002\u0010@\u001a\u0004\u0008A\u0010?\u00a8\u0006c"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
        "",
        "address",
        "",
        "kind",
        "",
        "id",
        "x",
        "y",
        "health",
        "spriteIndex",
        "frameIndex",
        "paletteBank",
        "vramTile",
        "flipX",
        "",
        "flipY",
        "z",
        "spriteOffsetX",
        "spriteOffsetY",
        "extraSpriteIndex",
        "eightBpp",
        "spriteOrientation",
        "customFrameList",
        "type",
        "type2",
        "authored",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;",
        "graphicsInitialized",
        "drawMode",
        "delayedRecordIndex",
        "delayedTimer",
        "<init>",
        "(JIIIIIIIIIZZIIIIZIJIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;ZILjava/lang/Integer;Ljava/lang/Integer;)V",
        "getAddress",
        "()J",
        "getKind",
        "()I",
        "getId",
        "getX",
        "getY",
        "getHealth",
        "getSpriteIndex",
        "getFrameIndex",
        "getPaletteBank",
        "getVramTile",
        "getFlipX",
        "()Z",
        "getFlipY",
        "getZ",
        "getSpriteOffsetX",
        "getSpriteOffsetY",
        "getExtraSpriteIndex",
        "getEightBpp",
        "getSpriteOrientation",
        "getCustomFrameList",
        "getType",
        "getType2",
        "getAuthored",
        "()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;",
        "getGraphicsInitialized",
        "getDrawMode",
        "getDelayedRecordIndex",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getDelayedTimer",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "component10",
        "component11",
        "component12",
        "component13",
        "component14",
        "component15",
        "component16",
        "component17",
        "component18",
        "component19",
        "component20",
        "component21",
        "component22",
        "component23",
        "component24",
        "component25",
        "component26",
        "copy",
        "(JIIIIIIIIIZZIIIIZIJIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;ZILjava/lang/Integer;Ljava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
        "equals",
        "other",
        "hashCode",
        "toString",
        "",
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
.field private final address:J

.field private final authored:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

.field private final customFrameList:J

.field private final delayedRecordIndex:Ljava/lang/Integer;

.field private final delayedTimer:Ljava/lang/Integer;

.field private final drawMode:I

.field private final eightBpp:Z

.field private final extraSpriteIndex:I

.field private final flipX:Z

.field private final flipY:Z

.field private final frameIndex:I

.field private final graphicsInitialized:Z

.field private final health:I

.field private final id:I

.field private final kind:I

.field private final paletteBank:I

.field private final spriteIndex:I

.field private final spriteOffsetX:I

.field private final spriteOffsetY:I

.field private final spriteOrientation:I

.field private final type:I

.field private final type2:I

.field private final vramTile:I

.field private final x:I

.field private final y:I

.field private final z:I


# direct methods
.method public constructor <init>(JIIIIIIIIIZZIIIIZIJIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;ZILjava/lang/Integer;Ljava/lang/Integer;)V
    .locals 16
    .param p1, "address"    # J
    .param p3, "kind"    # I
    .param p4, "id"    # I
    .param p5, "x"    # I
    .param p6, "y"    # I
    .param p7, "health"    # I
    .param p8, "spriteIndex"    # I
    .param p9, "frameIndex"    # I
    .param p10, "paletteBank"    # I
    .param p11, "vramTile"    # I
    .param p12, "flipX"    # Z
    .param p13, "flipY"    # Z
    .param p14, "z"    # I
    .param p15, "spriteOffsetX"    # I
    .param p16, "spriteOffsetY"    # I
    .param p17, "extraSpriteIndex"    # I
    .param p18, "eightBpp"    # Z
    .param p19, "spriteOrientation"    # I
    .param p20, "customFrameList"    # J
    .param p22, "type"    # I
    .param p23, "type2"    # I
    .param p24, "authored"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;
    .param p25, "graphicsInitialized"    # Z
    .param p26, "drawMode"    # I
    .param p27, "delayedRecordIndex"    # Ljava/lang/Integer;
    .param p28, "delayedTimer"    # Ljava/lang/Integer;

    .line 25
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 26
    move-wide/from16 v1, p1

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->address:J

    .line 27
    move/from16 v3, p3

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->kind:I

    .line 28
    move/from16 v4, p4

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->id:I

    .line 29
    move/from16 v5, p5

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->x:I

    .line 30
    move/from16 v6, p6

    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->y:I

    .line 31
    move/from16 v7, p7

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->health:I

    .line 32
    move/from16 v8, p8

    iput v8, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteIndex:I

    .line 33
    move/from16 v9, p9

    iput v9, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->frameIndex:I

    .line 34
    move/from16 v10, p10

    iput v10, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->paletteBank:I

    .line 35
    move/from16 v11, p11

    iput v11, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->vramTile:I

    .line 36
    move/from16 v12, p12

    iput-boolean v12, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->flipX:Z

    .line 37
    move/from16 v13, p13

    iput-boolean v13, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->flipY:Z

    .line 39
    move/from16 v14, p14

    iput v14, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->z:I

    .line 41
    move/from16 v15, p15

    iput v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOffsetX:I

    .line 42
    move/from16 v1, p16

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOffsetY:I

    .line 44
    move/from16 v2, p17

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->extraSpriteIndex:I

    .line 45
    move/from16 v1, p18

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->eightBpp:Z

    .line 46
    move/from16 v1, p19

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOrientation:I

    .line 48
    move-wide/from16 v1, p20

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->customFrameList:J

    .line 50
    move/from16 v1, p22

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->type:I

    .line 51
    move/from16 v2, p23

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->type2:I

    .line 56
    move-object/from16 v1, p24

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->authored:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    .line 58
    move/from16 v1, p25

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->graphicsInitialized:Z

    .line 60
    move/from16 v1, p26

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->drawMode:I

    .line 62
    move-object/from16 v1, p27

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedRecordIndex:Ljava/lang/Integer;

    .line 64
    move-object/from16 v1, p28

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedTimer:Ljava/lang/Integer;

    .line 25
    return-void
.end method

.method public synthetic constructor <init>(JIIIIIIIIIZZIIIIZIJIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;ZILjava/lang/Integer;Ljava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 31

    .line 25
    const/high16 v0, 0x400000

    and-int v0, p29, v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 58
    move/from16 v27, v1

    goto :goto_0

    .line 25
    :cond_0
    move/from16 v27, p25

    :goto_0
    const/high16 v0, 0x800000

    and-int v0, p29, v0

    if-eqz v0, :cond_1

    .line 60
    move/from16 v28, v1

    goto :goto_1

    .line 25
    :cond_1
    move/from16 v28, p26

    :goto_1
    const/high16 v0, 0x1000000

    and-int v0, p29, v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 62
    move-object/from16 v29, v1

    goto :goto_2

    .line 25
    :cond_2
    move-object/from16 v29, p27

    :goto_2
    const/high16 v0, 0x2000000

    and-int v0, p29, v0

    if-eqz v0, :cond_3

    .line 64
    move-object/from16 v30, v1

    goto :goto_3

    .line 25
    :cond_3
    move-object/from16 v30, p28

    :goto_3
    move-object/from16 v2, p0

    move-wide/from16 v3, p1

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move/from16 v13, p11

    move/from16 v14, p12

    move/from16 v15, p13

    move/from16 v16, p14

    move/from16 v17, p15

    move/from16 v18, p16

    move/from16 v19, p17

    move/from16 v20, p18

    move/from16 v21, p19

    move-wide/from16 v22, p20

    move/from16 v24, p22

    move/from16 v25, p23

    move-object/from16 v26, p24

    invoke-direct/range {v2 .. v30}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;-><init>(JIIIIIIIIIZZIIIIZIJIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;ZILjava/lang/Integer;Ljava/lang/Integer;)V

    .line 65
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;JIIIIIIIIIZZIIIIZIJIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;ZILjava/lang/Integer;Ljava/lang/Integer;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p29

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-wide v2, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->address:J

    goto :goto_0

    :cond_0
    move-wide/from16 v2, p1

    :goto_0
    and-int/lit8 v4, v1, 0x2

    if-eqz v4, :cond_1

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->kind:I

    goto :goto_1

    :cond_1
    move/from16 v4, p3

    :goto_1
    and-int/lit8 v5, v1, 0x4

    if-eqz v5, :cond_2

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->id:I

    goto :goto_2

    :cond_2
    move/from16 v5, p4

    :goto_2
    and-int/lit8 v6, v1, 0x8

    if-eqz v6, :cond_3

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->x:I

    goto :goto_3

    :cond_3
    move/from16 v6, p5

    :goto_3
    and-int/lit8 v7, v1, 0x10

    if-eqz v7, :cond_4

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->y:I

    goto :goto_4

    :cond_4
    move/from16 v7, p6

    :goto_4
    and-int/lit8 v8, v1, 0x20

    if-eqz v8, :cond_5

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->health:I

    goto :goto_5

    :cond_5
    move/from16 v8, p7

    :goto_5
    and-int/lit8 v9, v1, 0x40

    if-eqz v9, :cond_6

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteIndex:I

    goto :goto_6

    :cond_6
    move/from16 v9, p8

    :goto_6
    and-int/lit16 v10, v1, 0x80

    if-eqz v10, :cond_7

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->frameIndex:I

    goto :goto_7

    :cond_7
    move/from16 v10, p9

    :goto_7
    and-int/lit16 v11, v1, 0x100

    if-eqz v11, :cond_8

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->paletteBank:I

    goto :goto_8

    :cond_8
    move/from16 v11, p10

    :goto_8
    and-int/lit16 v12, v1, 0x200

    if-eqz v12, :cond_9

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->vramTile:I

    goto :goto_9

    :cond_9
    move/from16 v12, p11

    :goto_9
    and-int/lit16 v13, v1, 0x400

    if-eqz v13, :cond_a

    iget-boolean v13, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->flipX:Z

    goto :goto_a

    :cond_a
    move/from16 v13, p12

    :goto_a
    and-int/lit16 v14, v1, 0x800

    if-eqz v14, :cond_b

    iget-boolean v14, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->flipY:Z

    goto :goto_b

    :cond_b
    move/from16 v14, p13

    :goto_b
    and-int/lit16 v15, v1, 0x1000

    if-eqz v15, :cond_c

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->z:I

    goto :goto_c

    :cond_c
    move/from16 v15, p14

    :goto_c
    move/from16 p14, v15

    and-int/lit16 v15, v1, 0x2000

    if-eqz v15, :cond_d

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOffsetX:I

    goto :goto_d

    :cond_d
    move/from16 v15, p15

    :goto_d
    move/from16 p15, v15

    and-int/lit16 v15, v1, 0x4000

    if-eqz v15, :cond_e

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOffsetY:I

    goto :goto_e

    :cond_e
    move/from16 v15, p16

    :goto_e
    const v16, 0x8000

    and-int v16, v1, v16

    move/from16 p16, v15

    if-eqz v16, :cond_f

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->extraSpriteIndex:I

    goto :goto_f

    :cond_f
    move/from16 v15, p17

    :goto_f
    const/high16 v16, 0x10000

    and-int v16, v1, v16

    move/from16 p17, v15

    if-eqz v16, :cond_10

    iget-boolean v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->eightBpp:Z

    goto :goto_10

    :cond_10
    move/from16 v15, p18

    :goto_10
    const/high16 v16, 0x20000

    and-int v16, v1, v16

    move/from16 p18, v15

    if-eqz v16, :cond_11

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOrientation:I

    goto :goto_11

    :cond_11
    move/from16 v15, p19

    :goto_11
    const/high16 v16, 0x40000

    and-int v16, v1, v16

    move/from16 p13, v14

    move/from16 p19, v15

    if-eqz v16, :cond_12

    iget-wide v14, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->customFrameList:J

    goto :goto_12

    :cond_12
    move-wide/from16 v14, p20

    :goto_12
    const/high16 v16, 0x80000

    and-int v16, v1, v16

    move-wide/from16 p20, v14

    if-eqz v16, :cond_13

    iget v14, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->type:I

    goto :goto_13

    :cond_13
    move/from16 v14, p22

    :goto_13
    const/high16 v15, 0x100000

    and-int/2addr v15, v1

    if-eqz v15, :cond_14

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->type2:I

    goto :goto_14

    :cond_14
    move/from16 v15, p23

    :goto_14
    const/high16 v16, 0x200000

    and-int v16, v1, v16

    move/from16 p23, v15

    if-eqz v16, :cond_15

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->authored:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    goto :goto_15

    :cond_15
    move-object/from16 v15, p24

    :goto_15
    const/high16 v16, 0x400000

    and-int v16, v1, v16

    move-object/from16 p24, v15

    if-eqz v16, :cond_16

    iget-boolean v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->graphicsInitialized:Z

    goto :goto_16

    :cond_16
    move/from16 v15, p25

    :goto_16
    const/high16 v16, 0x800000

    and-int v16, v1, v16

    move/from16 p25, v15

    if-eqz v16, :cond_17

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->drawMode:I

    goto :goto_17

    :cond_17
    move/from16 v15, p26

    :goto_17
    const/high16 v16, 0x1000000

    and-int v16, v1, v16

    move/from16 p26, v15

    if-eqz v16, :cond_18

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedRecordIndex:Ljava/lang/Integer;

    goto :goto_18

    :cond_18
    move-object/from16 v15, p27

    :goto_18
    const/high16 v16, 0x2000000

    and-int v1, v1, v16

    if-eqz v1, :cond_19

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedTimer:Ljava/lang/Integer;

    goto :goto_19

    :cond_19
    move-object/from16 v1, p28

    :goto_19
    move-wide/from16 p1, v2

    move/from16 p3, v4

    move/from16 p4, v5

    move/from16 p5, v6

    move/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move/from16 p9, v10

    move/from16 p10, v11

    move/from16 p11, v12

    move/from16 p12, v13

    move/from16 p22, v14

    move-object/from16 p27, v15

    move-object/from16 p28, v1

    invoke-virtual/range {p0 .. p28}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->copy(JIIIIIIIIIZZIIIIZIJIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;ZILjava/lang/Integer;Ljava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->address:J

    return-wide v0
.end method

.method public final component10()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->vramTile:I

    return v0
.end method

.method public final component11()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->flipX:Z

    return v0
.end method

.method public final component12()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->flipY:Z

    return v0
.end method

.method public final component13()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->z:I

    return v0
.end method

.method public final component14()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOffsetX:I

    return v0
.end method

.method public final component15()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOffsetY:I

    return v0
.end method

.method public final component16()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->extraSpriteIndex:I

    return v0
.end method

.method public final component17()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->eightBpp:Z

    return v0
.end method

.method public final component18()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOrientation:I

    return v0
.end method

.method public final component19()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->customFrameList:J

    return-wide v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->kind:I

    return v0
.end method

.method public final component20()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->type:I

    return v0
.end method

.method public final component21()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->type2:I

    return v0
.end method

.method public final component22()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->authored:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    return-object v0
.end method

.method public final component23()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->graphicsInitialized:Z

    return v0
.end method

.method public final component24()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->drawMode:I

    return v0
.end method

.method public final component25()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedRecordIndex:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component26()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedTimer:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->id:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->x:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->y:I

    return v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->health:I

    return v0
.end method

.method public final component7()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteIndex:I

    return v0
.end method

.method public final component8()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->frameIndex:I

    return v0
.end method

.method public final component9()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->paletteBank:I

    return v0
.end method

.method public final copy(JIIIIIIIIIZZIIIIZIJIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;ZILjava/lang/Integer;Ljava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .locals 30

    move-wide/from16 v1, p1

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    move/from16 v13, p13

    move/from16 v14, p14

    move/from16 v15, p15

    move/from16 v16, p16

    move/from16 v17, p17

    move/from16 v18, p18

    move/from16 v19, p19

    move-wide/from16 v20, p20

    move/from16 v22, p22

    move/from16 v23, p23

    move-object/from16 v24, p24

    move/from16 v25, p25

    move/from16 v26, p26

    move-object/from16 v27, p27

    move-object/from16 v28, p28

    new-instance v29, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-object/from16 v0, v29

    invoke-direct/range {v0 .. v28}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;-><init>(JIIIIIIIIIZZIIIIZIJIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;ZILjava/lang/Integer;Ljava/lang/Integer;)V

    return-object v29
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->address:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->address:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->kind:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->kind:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->id:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->id:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->x:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->x:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->y:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->y:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->health:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->health:I

    if-eq v3, v4, :cond_7

    return v2

    :cond_7
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteIndex:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteIndex:I

    if-eq v3, v4, :cond_8

    return v2

    :cond_8
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->frameIndex:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->frameIndex:I

    if-eq v3, v4, :cond_9

    return v2

    :cond_9
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->paletteBank:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->paletteBank:I

    if-eq v3, v4, :cond_a

    return v2

    :cond_a
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->vramTile:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->vramTile:I

    if-eq v3, v4, :cond_b

    return v2

    :cond_b
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->flipX:Z

    iget-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->flipX:Z

    if-eq v3, v4, :cond_c

    return v2

    :cond_c
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->flipY:Z

    iget-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->flipY:Z

    if-eq v3, v4, :cond_d

    return v2

    :cond_d
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->z:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->z:I

    if-eq v3, v4, :cond_e

    return v2

    :cond_e
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOffsetX:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOffsetX:I

    if-eq v3, v4, :cond_f

    return v2

    :cond_f
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOffsetY:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOffsetY:I

    if-eq v3, v4, :cond_10

    return v2

    :cond_10
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->extraSpriteIndex:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->extraSpriteIndex:I

    if-eq v3, v4, :cond_11

    return v2

    :cond_11
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->eightBpp:Z

    iget-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->eightBpp:Z

    if-eq v3, v4, :cond_12

    return v2

    :cond_12
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOrientation:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOrientation:I

    if-eq v3, v4, :cond_13

    return v2

    :cond_13
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->customFrameList:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->customFrameList:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_14

    return v2

    :cond_14
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->type:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->type:I

    if-eq v3, v4, :cond_15

    return v2

    :cond_15
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->type2:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->type2:I

    if-eq v3, v4, :cond_16

    return v2

    :cond_16
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->authored:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->authored:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17

    return v2

    :cond_17
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->graphicsInitialized:Z

    iget-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->graphicsInitialized:Z

    if-eq v3, v4, :cond_18

    return v2

    :cond_18
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->drawMode:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->drawMode:I

    if-eq v3, v4, :cond_19

    return v2

    :cond_19
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedRecordIndex:Ljava/lang/Integer;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedRecordIndex:Ljava/lang/Integer;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    return v2

    :cond_1a
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedTimer:Ljava/lang/Integer;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedTimer:Ljava/lang/Integer;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    return v2

    :cond_1b
    return v0
.end method

.method public final getAddress()J
    .locals 2

    .line 26
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->address:J

    return-wide v0
.end method

.method public final getAuthored()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->authored:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    return-object v0
.end method

.method public final getCustomFrameList()J
    .locals 2

    .line 48
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->customFrameList:J

    return-wide v0
.end method

.method public final getDelayedRecordIndex()Ljava/lang/Integer;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedRecordIndex:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getDelayedTimer()Ljava/lang/Integer;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedTimer:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getDrawMode()I
    .locals 1

    .line 60
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->drawMode:I

    return v0
.end method

.method public final getEightBpp()Z
    .locals 1

    .line 45
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->eightBpp:Z

    return v0
.end method

.method public final getExtraSpriteIndex()I
    .locals 1

    .line 44
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->extraSpriteIndex:I

    return v0
.end method

.method public final getFlipX()Z
    .locals 1

    .line 36
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->flipX:Z

    return v0
.end method

.method public final getFlipY()Z
    .locals 1

    .line 37
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->flipY:Z

    return v0
.end method

.method public final getFrameIndex()I
    .locals 1

    .line 33
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->frameIndex:I

    return v0
.end method

.method public final getGraphicsInitialized()Z
    .locals 1

    .line 58
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->graphicsInitialized:Z

    return v0
.end method

.method public final getHealth()I
    .locals 1

    .line 31
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->health:I

    return v0
.end method

.method public final getId()I
    .locals 1

    .line 28
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->id:I

    return v0
.end method

.method public final getKind()I
    .locals 1

    .line 27
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->kind:I

    return v0
.end method

.method public final getPaletteBank()I
    .locals 1

    .line 34
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->paletteBank:I

    return v0
.end method

.method public final getSpriteIndex()I
    .locals 1

    .line 32
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteIndex:I

    return v0
.end method

.method public final getSpriteOffsetX()I
    .locals 1

    .line 41
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOffsetX:I

    return v0
.end method

.method public final getSpriteOffsetY()I
    .locals 1

    .line 42
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOffsetY:I

    return v0
.end method

.method public final getSpriteOrientation()I
    .locals 1

    .line 46
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOrientation:I

    return v0
.end method

.method public final getType()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->type:I

    return v0
.end method

.method public final getType2()I
    .locals 1

    .line 51
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->type2:I

    return v0
.end method

.method public final getVramTile()I
    .locals 1

    .line 35
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->vramTile:I

    return v0
.end method

.method public final getX()I
    .locals 1

    .line 29
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->x:I

    return v0
.end method

.method public final getY()I
    .locals 1

    .line 30
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->y:I

    return v0
.end method

.method public final getZ()I
    .locals 1

    .line 39
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->z:I

    return v0
.end method

.method public hashCode()I
    .locals 4

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->address:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->kind:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->x:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->y:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->health:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteIndex:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->frameIndex:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->paletteBank:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->vramTile:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->flipX:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->flipY:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->z:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOffsetX:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOffsetY:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->extraSpriteIndex:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->eightBpp:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOrientation:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->customFrameList:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->type:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->type2:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->authored:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->authored:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->graphicsInitialized:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->drawMode:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedRecordIndex:Ljava/lang/Integer;

    if-nez v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedRecordIndex:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedTimer:Ljava/lang/Integer;

    if-nez v2, :cond_2

    goto :goto_2

    :cond_2
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedTimer:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v3

    :goto_2
    add-int/2addr v1, v3

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 30

    move-object/from16 v0, p0

    iget-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->address:J

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->kind:I

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->id:I

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->x:I

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->y:I

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->health:I

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteIndex:I

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->frameIndex:I

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->paletteBank:I

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->vramTile:I

    iget-boolean v12, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->flipX:Z

    iget-boolean v13, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->flipY:Z

    iget v14, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->z:I

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOffsetX:I

    move/from16 v16, v15

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOffsetY:I

    move/from16 v17, v15

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->extraSpriteIndex:I

    move/from16 v18, v15

    iget-boolean v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->eightBpp:Z

    move/from16 v19, v15

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->spriteOrientation:I

    move/from16 v20, v14

    move/from16 v21, v15

    iget-wide v14, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->customFrameList:J

    move-wide/from16 v22, v14

    iget v14, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->type:I

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->type2:I

    move/from16 v24, v15

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->authored:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    move-object/from16 v25, v15

    iget-boolean v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->graphicsInitialized:Z

    move/from16 v26, v15

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->drawMode:I

    move/from16 v27, v15

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedRecordIndex:Ljava/lang/Integer;

    move-object/from16 v28, v15

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->delayedTimer:Ljava/lang/Integer;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v29, v15

    const-string v15, "MinishCapActor(address="

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", kind="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", x="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", health="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", spriteIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", frameIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", paletteBank="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", vramTile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", flipX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", flipY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", z="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", spriteOffsetX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", spriteOffsetY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", extraSpriteIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", eightBpp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", spriteOrientation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", customFrameList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v1, v22

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", type2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v24

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", authored="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v25

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", graphicsInitialized="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v26

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", drawMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", delayedRecordIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", delayedTimer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
