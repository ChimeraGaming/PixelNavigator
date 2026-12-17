.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/RomVersions$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Ljava/util/Map;

.field public final synthetic f$2:Landroid/app/Activity;

.field public final synthetic f$3:Ljava/lang/Object;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Ljava/util/Map;Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RomVersions$$ExternalSyntheticLambda2;->f$0:Ljava/util/List;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RomVersions$$ExternalSyntheticLambda2;->f$1:Ljava/util/Map;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/RomVersions$$ExternalSyntheticLambda2;->f$2:Landroid/app/Activity;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/RomVersions$$ExternalSyntheticLambda2;->f$3:Ljava/lang/Object;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/RomVersions$$ExternalSyntheticLambda2;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RomVersions$$ExternalSyntheticLambda2;->f$0:Ljava/util/List;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RomVersions$$ExternalSyntheticLambda2;->f$1:Ljava/util/Map;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RomVersions$$ExternalSyntheticLambda2;->f$2:Landroid/app/Activity;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/RomVersions$$ExternalSyntheticLambda2;->f$3:Ljava/lang/Object;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/RomVersions$$ExternalSyntheticLambda2;->f$4:Ljava/lang/String;

    move-object v5, p1

    move v6, p2

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/RomVersions;->lambda$chooseLaunch$1(Ljava/util/List;Ljava/util/Map;Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
