.class final Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;
.super Ljava/lang/Object;
.source "AlttpTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Update"
.end annotation


# instance fields
.field final image:Landroid/graphics/Bitmap;

.field final key:Ljava/lang/String;

.field final live:Z

.field final map:Lorg/json/JSONObject;

.field final markers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;",
            ">;"
        }
    .end annotation
.end field

.field final overlay:Landroid/graphics/Bitmap;

.field final overlayMap:Lorg/json/JSONObject;

.field final snapshot:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;


# direct methods
.method constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Lorg/json/JSONObject;Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;ZLjava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Bitmap;",
            "Lorg/json/JSONObject;",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;",
            "Z",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;",
            ">;)V"
        }
    .end annotation

    .line 347
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->map:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->image:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->overlay:Landroid/graphics/Bitmap;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->overlayMap:Lorg/json/JSONObject;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->snapshot:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->live:Z

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->markers:Ljava/util/ArrayList;

    return-void
.end method
