.class public final Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
.super Ljava/lang/Object;
.source "RetroArchLauncher.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Target"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRetroArchLauncher.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RetroArchLauncher.kt\ncom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,206:1\n1#2:207\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0015\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0007H\u00c6\u0003J\u000e\u0010\u0019\u001a\u00020\tH\u00c0\u0003\u00a2\u0006\u0002\u0008\u001aJ=\u0010\u001b\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\tH\u00c6\u0001J\u0013\u0010\u001c\u001a\u00020\u00072\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001e\u001a\u00020\u001fH\u00d6\u0001J\t\u0010 \u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0010R\u0014\u0010\u0008\u001a\u00020\tX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0013\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\u0014\u0010\r\u00a8\u0006!"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;",
        "",
        "packageName",
        "",
        "label",
        "versionName",
        "isRunning",
        "",
        "launchIntent",
        "Landroid/content/Intent;",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/Intent;)V",
        "getPackageName",
        "()Ljava/lang/String;",
        "getLabel",
        "getVersionName",
        "()Z",
        "getLaunchIntent$app_debug",
        "()Landroid/content/Intent;",
        "displayName",
        "getDisplayName",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component5$app_debug",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
        "toString",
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
.field private final isRunning:Z

.field private final label:Ljava/lang/String;

.field private final launchIntent:Landroid/content/Intent;

.field private final packageName:Ljava/lang/String;

.field private final versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/Intent;)V
    .locals 1
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "label"    # Ljava/lang/String;
    .param p3, "versionName"    # Ljava/lang/String;
    .param p4, "isRunning"    # Z
    .param p5, "launchIntent"    # Landroid/content/Intent;

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "label"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "launchIntent"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->packageName:Ljava/lang/String;

    .line 18
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->label:Ljava/lang/String;

    .line 19
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->versionName:Ljava/lang/String;

    .line 20
    iput-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->isRunning:Z

    .line 21
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->launchIntent:Landroid/content/Intent;

    .line 16
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/Intent;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->packageName:Ljava/lang/String;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->label:Ljava/lang/String;

    :cond_1
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->versionName:Ljava/lang/String;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->isRunning:Z

    :cond_3
    move v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->launchIntent:Landroid/content/Intent;

    :cond_4
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-object p5, v0

    move p6, v1

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/Intent;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->label:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->versionName:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->isRunning:Z

    return v0
.end method

.method public final component5$app_debug()Landroid/content/Intent;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->launchIntent:Landroid/content/Intent;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/Intent;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    .locals 7

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "label"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "launchIntent"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/Intent;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->packageName:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->packageName:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->label:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->label:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->versionName:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->versionName:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->isRunning:Z

    iget-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->isRunning:Z

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->launchIntent:Landroid/content/Intent;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->launchIntent:Landroid/content/Intent;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getDisplayName()Ljava/lang/String;
    .locals 8

    .line 24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v1, v0

    .local v1, "$this$_get_displayName__u24lambda_u241":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .line 25
    .local v2, "$i$a$-buildString-RetroArchLauncher$Target$displayName$1":I
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->label:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    nop

    .line 27
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->packageName:Ljava/lang/String;

    const-string v4, "com.retroarch.aarch64"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, " [ARM64]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 28
    :cond_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->packageName:Ljava/lang/String;

    const-string v4, "com.retroarch"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, " [official]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 29
    :cond_1
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->packageName:Ljava/lang/String;

    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, "retroarch"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x1

    invoke-static {v3, v4, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, " [RetroArch]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    :cond_2
    :goto_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->versionName:Ljava/lang/String;

    if-eqz v3, :cond_4

    move-object v4, v3

    .line 207
    .local v4, "p0":Ljava/lang/String;
    const/4 v5, 0x0

    .local v5, "$i$a$-takeIf-RetroArchLauncher$Target$displayName$1$1":I
    const/4 v6, 0x0

    .line 31
    .local v6, "$i$f$_get_displayName_$lambda$1$stub_for_inlining":I
    move-object v7, v4

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    .end local v4    # "p0":Ljava/lang/String;
    .end local v5    # "$i$a$-takeIf-RetroArchLauncher$Target$displayName$1$1":I
    .end local v6    # "$i$f$_get_displayName_$lambda$1$stub_for_inlining":I
    if-nez v7, :cond_3

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_4

    .line 207
    .local v3, "it":Ljava/lang/String;
    const/4 v4, 0x0

    .line 31
    .local v4, "$i$a$-let-RetroArchLauncher$Target$displayName$1$2":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .end local v3    # "it":Ljava/lang/String;
    .end local v4    # "$i$a$-let-RetroArchLauncher$Target$displayName$1$2":I
    :cond_4
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->isRunning:Z

    if-eqz v3, :cond_5

    const-string v3, " (running)"

    goto :goto_2

    :cond_5
    const-string v3, " (not running)"

    :goto_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    const-string v3, " \u2022 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    nop

    .line 24
    .end local v1    # "$this$_get_displayName__u24lambda_u241":Ljava/lang/StringBuilder;
    .end local v2    # "$i$a$-buildString-RetroArchLauncher$Target$displayName$1":I
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    return-object v0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->label:Ljava/lang/String;

    return-object v0
.end method

.method public final getLaunchIntent$app_debug()Landroid/content/Intent;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->launchIntent:Landroid/content/Intent;

    return-object v0
.end method

.method public final getPackageName()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public final getVersionName()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->versionName:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->packageName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->label:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->versionName:Ljava/lang/String;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->versionName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->isRunning:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->launchIntent:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public final isRunning()Z
    .locals 1

    .line 20
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->isRunning:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->packageName:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->label:Ljava/lang/String;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->versionName:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->isRunning:Z

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->launchIntent:Landroid/content/Intent;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Target(packageName="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", label="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", versionName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isRunning="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", launchIntent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
