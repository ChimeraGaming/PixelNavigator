.class public final synthetic Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda120;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/GameProfile;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/MainActivity;Lcom/chimeragaming/pixelnavigator/GameProfile;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda120;->f$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda120;->f$1:Lcom/chimeragaming/pixelnavigator/GameProfile;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda120;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda120;->f$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda120;->f$1:Lcom/chimeragaming/pixelnavigator/GameProfile;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda120;->f$2:I

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/MainActivity;->$r8$lambda$yZmQaieeuI_NX-YoA5eCtHXLNo4(Lcom/chimeragaming/pixelnavigator/MainActivity;Lcom/chimeragaming/pixelnavigator/GameProfile;I)V

    return-void
.end method
