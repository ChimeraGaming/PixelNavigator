.class public final Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;
.super Landroid/widget/FrameLayout;
.source "CompanionHudView.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;,
        Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Companion;,
        Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;,
        Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;,
        Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCompanionHudView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CompanionHudView.kt\ncom/chimeragaming/pixelnavigator/ui/CompanionHudView\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,726:1\n1#2:727\n2669#3,7:728\n1863#3,2:735\n1557#3:740\n1628#3,3:741\n360#3,7:744\n1755#3,2:751\n1755#3,3:753\n1757#3:756\n13544#4,3:737\n*S KotlinDebug\n*F\n+ 1 CompanionHudView.kt\ncom/chimeragaming/pixelnavigator/ui/CompanionHudView\n*L\n177#1:728,7\n185#1:735,2\n632#1:740\n632#1:741,3\n634#1:744,7\n72#1:751,2\n73#1:753,3\n72#1:756\n330#1:737,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00d6\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0018\n\u0002\u0008\u0007\n\u0002\u0010\u0006\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0016\u0018\u0000 \u0093\u00012\u00020\u0001:\u0008\u0090\u0001\u0091\u0001\u0092\u0001\u0093\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u000c\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\t\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\u0006\u0010?\u001a\u00020\u0010J\u0018\u0010@\u001a\u00020\n2\u0006\u0010A\u001a\u00020B2\u0006\u0010C\u001a\u00020BH\u0014J0\u0010D\u001a\u00020\n2\u0006\u0010E\u001a\u00020\u00102\u0006\u0010F\u001a\u00020B2\u0006\u0010G\u001a\u00020B2\u0006\u0010H\u001a\u00020B2\u0006\u0010I\u001a\u00020BH\u0014J\u0010\u0010J\u001a\u00020\n2\u0006\u0010K\u001a\u00020LH\u0014J\u0010\u0010M\u001a\u00020\n2\u0006\u0010K\u001a\u00020LH\u0002J0\u0010N\u001a\u00020\n2\u0006\u0010K\u001a\u00020L2\u0006\u0010O\u001a\u00020>2\u0006\u0010P\u001a\u00020:2\u0006\u0010Q\u001a\u00020:2\u0006\u0010R\u001a\u00020:H\u0002J\u0018\u0010S\u001a\u00020\n2\u0006\u0010K\u001a\u00020L2\u0006\u0010T\u001a\u00020UH\u0002J\u0018\u0010V\u001a\u00020\n2\u0006\u0010K\u001a\u00020L2\u0006\u0010T\u001a\u00020UH\u0002J \u0010W\u001a\u00020\n2\u0006\u0010K\u001a\u00020L2\u0006\u0010X\u001a\u00020Y2\u0006\u0010Z\u001a\u00020[H\u0002J8\u0010\\\u001a\u00020\n2\u0006\u0010K\u001a\u00020L2\u0006\u0010]\u001a\u00020B2\u0006\u0010^\u001a\u00020\u00102\u0006\u0010P\u001a\u00020:2\u0006\u0010Q\u001a\u00020:2\u0006\u0010R\u001a\u00020:H\u0002J8\u0010_\u001a\u00020\n2\u0006\u0010`\u001a\u00020\u001a2\u0006\u0010P\u001a\u00020:2\u0006\u0010Q\u001a\u00020:2\u0006\u0010R\u001a\u00020:2\u0006\u0010a\u001a\u00020B2\u0006\u0010b\u001a\u00020cH\u0002J&\u0010d\u001a\u00020\n2\u0006\u0010K\u001a\u00020L2\u0006\u0010X\u001a\u00020Y2\u000c\u0010e\u001a\u0008\u0012\u0004\u0012\u00020g0fH\u0002J \u0010h\u001a\u00020\n2\u0006\u0010K\u001a\u00020L2\u0006\u0010i\u001a\u00020\u00122\u0006\u0010j\u001a\u00020YH\u0002J\u0018\u0010k\u001a\u00020\n2\u0006\u0010l\u001a\u00020B2\u0006\u0010m\u001a\u00020BH\u0002J\u0010\u0010n\u001a\u00020\n2\u0006\u0010O\u001a\u00020>H\u0002J\u001a\u0010o\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020>\u0012\u0004\u0012\u00020q0p0fH\u0002J\u000e\u0010r\u001a\u0008\u0012\u0004\u0012\u00020Y0fH\u0002J\u0008\u0010s\u001a\u00020\u0007H\u0002J\u0014\u0010t\u001a\u000e\u0012\u0004\u0012\u00020q\u0012\u0004\u0012\u00020q0pH\u0002J\u0008\u0010u\u001a\u00020\u0007H\u0002J\u0008\u0010v\u001a\u00020\u0007H\u0002J \u0010w\u001a\u00020x2\u0006\u0010y\u001a\u00020q2\u0006\u0010z\u001a\u00020q2\u0006\u0010{\u001a\u00020\u0010H\u0002J \u0010|\u001a\u00020x2\u0006\u0010y\u001a\u00020q2\u0006\u0010z\u001a\u00020q2\u0006\u0010{\u001a\u00020\u0010H\u0002J-\u0010}\u001a\u00020~2\u0006\u0010\u007f\u001a\u00020q2\u0007\u0010\u0080\u0001\u001a\u00020:2\u0007\u0010\u0081\u0001\u001a\u00020B2\t\u0008\u0002\u0010\u0082\u0001\u001a\u00020\u0010H\u0002J\u0011\u0010\u0083\u0001\u001a\u00020Y2\u0006\u0010X\u001a\u00020YH\u0002J\u0014\u0010\u0084\u0001\u001a\u00020B2\t\u0008\u0002\u0010\u0085\u0001\u001a\u00020BH\u0002J\t\u0010\u0086\u0001\u001a\u00020YH\u0002J)\u0010\u0083\u0001\u001a\u00020Y2\u0006\u0010F\u001a\u00020:2\u0006\u0010G\u001a\u00020:2\u0006\u0010H\u001a\u00020:2\u0006\u0010I\u001a\u00020:H\u0002J\u0011\u0010\u0087\u0001\u001a\u00020:2\u0006\u0010\u007f\u001a\u00020:H\u0002J\u001b\u0010\u0088\u0001\u001a\u00020\n2\u0007\u0010\u0089\u0001\u001a\u0002012\u0007\u0010\u008a\u0001\u001a\u00020YH\u0002J\u001a\u0010\u008b\u0001\u001a\u00020\n2\u0007\u0010\u008c\u0001\u001a\u00020\u00072\u0006\u0010X\u001a\u000201H\u0002J\u001a\u0010\u008d\u0001\u001a\u00020\n2\u0007\u0010\u008c\u0001\u001a\u00020\u00072\u0006\u0010X\u001a\u000201H\u0002J\u0011\u0010\u008e\u0001\u001a\u00020B2\u0006\u0010\u007f\u001a\u00020BH\u0002J\t\u0010\u008f\u0001\u001a\u00020\nH\u0014R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0018\u0010\u0011\u001a\n \u0013*\u0004\u0018\u00010\u00120\u0012X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0014R\u0018\u0010\u0015\u001a\n \u0013*\u0004\u0018\u00010\u00120\u0012X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0014R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001d\u0010\u001b\u001a\u0004\u0018\u00010\u001c8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001f\u0010 \u001a\u0004\u0008\u001d\u0010\u001eR\u000e\u0010!\u001a\u00020\"X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010#\u001a\u00020\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010%R\u000e\u0010&\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010(\u001a\u0004\u0018\u00010)X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u000201X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u000201X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00103\u001a\u000201X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00104\u001a\u000201X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00105\u001a\u000201X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00106\u001a\u000201X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00107\u001a\u000208X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u00020:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020>X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0094\u0001"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;",
        "Landroid/widget/FrameLayout;",
        "context",
        "Landroid/content/Context;",
        "game",
        "Lcom/chimeragaming/pixelnavigator/GameProfile;",
        "mapView",
        "Landroid/view/View;",
        "onHub",
        "Lkotlin/Function0;",
        "",
        "<init>",
        "(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;Landroid/view/View;Lkotlin/jvm/functions/Function0;)V",
        "telemetrySource",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;",
        "hasNationalDex",
        "",
        "topFrame",
        "Landroid/graphics/Bitmap;",
        "kotlin.jvm.PlatformType",
        "Landroid/graphics/Bitmap;",
        "bottomFrame",
        "artworkPaint",
        "Landroid/graphics/Paint;",
        "uiPaint",
        "iconPath",
        "Landroid/graphics/Path;",
        "badgeArtwork",
        "Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;",
        "getBadgeArtwork",
        "()Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;",
        "badgeArtwork$delegate",
        "Lkotlin/Lazy;",
        "unearnedBadgeFilter",
        "Landroid/graphics/ColorMatrixColorFilter;",
        "mapPage",
        "getMapPage",
        "()Landroid/widget/FrameLayout;",
        "questPage",
        "settingsPage",
        "dexPage",
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;",
        "content",
        "questsHit",
        "mapHit",
        "settingsHit",
        "dexHit",
        "hubHit",
        "contentRect",
        "Landroid/graphics/Rect;",
        "questsRect",
        "mapRect",
        "settingsRect",
        "dexRect",
        "hubRect",
        "layout",
        "Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;",
        "artLeft",
        "",
        "artTop",
        "artScale",
        "activeTab",
        "Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;",
        "isMapVisible",
        "onMeasure",
        "widthMeasureSpec",
        "",
        "heightMeasureSpec",
        "onLayout",
        "changed",
        "left",
        "top",
        "right",
        "bottom",
        "onDraw",
        "canvas",
        "Landroid/graphics/Canvas;",
        "drawNavigation",
        "drawTabIcon",
        "tab",
        "cx",
        "cy",
        "radius",
        "drawStatus",
        "telemetry",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;",
        "drawBottomPanels",
        "drawBadges",
        "rect",
        "Landroid/graphics/RectF;",
        "badges",
        "",
        "drawBadgePreview",
        "index",
        "earned",
        "regularPolygon",
        "path",
        "points",
        "rotation",
        "",
        "drawParty",
        "party",
        "",
        "Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;",
        "drawPartySprite",
        "bitmap",
        "slot",
        "calculateGeometry",
        "width",
        "height",
        "showTab",
        "navigationTabs",
        "Lkotlin/Pair;",
        "",
        "navigationBounds",
        "buildQuestPage",
        "questEmptyState",
        "buildSettingsPage",
        "gameMapViewDropdown",
        "settingSwitch",
        "Landroid/widget/Switch;",
        "label",
        "key",
        "default",
        "gameSettingSwitch",
        "text",
        "Landroid/widget/TextView;",
        "value",
        "size",
        "color",
        "bold",
        "artRect",
        "badgeRowCount",
        "count",
        "badgeLayoutBounds",
        "artPx",
        "setRect",
        "target",
        "reference",
        "measureExactly",
        "view",
        "layoutAt",
        "dp",
        "onDetachedFromWindow",
        "Tab",
        "BadgeArtwork",
        "HudLayout",
        "Companion",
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
.field private static final COMPACT_LAYOUT:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

.field public static final Companion:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Companion;

.field private static final WIDE_LAYOUT:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;


# instance fields
.field private gamePages:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;
.field private activeTab:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

.field private artLeft:F

.field private artScale:F

.field private artTop:F

.field private final artworkPaint:Landroid/graphics/Paint;

.field private final badgeArtwork$delegate:Lkotlin/Lazy;

.field private final bottomFrame:Landroid/graphics/Bitmap;

.field private final content:Landroid/widget/FrameLayout;

.field private final contentRect:Landroid/graphics/Rect;

.field private final dexHit:Landroid/view/View;

.field private final dexPage:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

.field private final dexRect:Landroid/graphics/Rect;

.field private final game:Lcom/chimeragaming/pixelnavigator/GameProfile;

.field private final hasNationalDex:Z

.field private final hubHit:Landroid/view/View;

.field private final hubRect:Landroid/graphics/Rect;

.field private final iconPath:Landroid/graphics/Path;

.field private layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

.field private final mapHit:Landroid/view/View;

.field private final mapPage:Landroid/widget/FrameLayout;

.field private final mapRect:Landroid/graphics/Rect;

.field private final questPage:Landroid/view/View;

.field private final questsHit:Landroid/view/View;

.field private final questsRect:Landroid/graphics/Rect;

.field private final settingsHit:Landroid/view/View;

.field private final settingsPage:Landroid/view/View;

.field private final settingsRect:Landroid/graphics/Rect;

.field private final telemetrySource:Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;

.field private final topFrame:Landroid/graphics/Bitmap;

.field private final uiPaint:Landroid/graphics/Paint;

.field private final unearnedBadgeFilter:Landroid/graphics/ColorMatrixColorFilter;


# direct methods
.method public static synthetic $r8$lambda$4tW8HJMYzStWLIRnMFrTdY3unbk(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dexHit$lambda$15$lambda$14(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$5YuCBtUTm55RHExYfWo8Wio36Og(Landroid/widget/Switch;Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Ljava/lang/String;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->gameSettingSwitch$lambda$52$lambda$51(Landroid/widget/Switch;Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Ljava/lang/String;Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$IZrlt9SSUhFgteydIiqIVqfG1zg(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->mapHit$lambda$11$lambda$10(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QXaDI2kfk8w22nj-aHgZCwDmIDY(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->_init_$lambda$19(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ScmJqfWdm5HUqWp3h9E694k_pYA(Landroid/widget/Switch;Ljava/lang/String;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingSwitch$lambda$50$lambda$49(Landroid/widget/Switch;Ljava/lang/String;Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$UNppDrauRBhAHSLNqn5-PB8xzbQ(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingsHit$lambda$13$lambda$12(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$YIQ2I89AOnAC8d4zyiqHUltQFXY(Landroid/view/View;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hubHit$lambda$18$lambda$17(Landroid/view/View;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$nTiTX3-qzWkGyZZmSKisbCbL2qw(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;)Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->badgeArtwork_delegate$lambda$3(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;)Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$o3GX2amXpe-SIYxyfYYSy0zesZM(Lkotlin/jvm/functions/Function0;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hubHit$lambda$18$lambda$16(Lkotlin/jvm/functions/Function0;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sGaqFTwm6jHnnMTTZWeWaF0Wzu0(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->questsHit$lambda$9$lambda$8(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 27

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->Companion:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Companion;

    .line 712
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    .line 713
    nop

    .line 714
    const/4 v1, 0x3

    new-array v2, v1, [Landroid/graphics/RectF;

    new-instance v3, Landroid/graphics/RectF;

    const/high16 v4, 0x43810000    # 258.0f

    const/high16 v5, 0x41300000    # 11.0f

    const/high16 v6, 0x41700000    # 15.0f

    const/high16 v7, 0x433e0000    # 190.0f

    invoke-direct {v3, v5, v6, v7, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v12, 0x0

    aput-object v3, v2, v12

    new-instance v3, Landroid/graphics/RectF;

    const v4, 0x43888000    # 273.0f

    const v6, 0x44024000    # 521.0f

    invoke-direct {v3, v5, v4, v7, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v13, 0x1

    aput-object v3, v2, v13

    new-instance v3, Landroid/graphics/RectF;

    const v4, 0x4405c000    # 535.0f

    const/high16 v6, 0x444a0000    # 808.0f

    invoke-direct {v3, v5, v4, v7, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v14, 0x2

    aput-object v3, v2, v14

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 715
    new-instance v8, Landroid/graphics/RectF;

    const/high16 v2, 0x42780000    # 62.0f

    const/high16 v3, 0x43530000    # 211.0f

    const/high16 v4, 0x41400000    # 12.0f

    const v9, 0x44cfa000    # 1661.0f

    invoke-direct {v8, v3, v4, v9, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v10, Landroid/graphics/RectF;

    const/high16 v2, 0x42800000    # 64.0f

    const v4, 0x444a4000    # 809.0f

    invoke-direct {v10, v3, v2, v9, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 716
    new-instance v11, Landroid/graphics/RectF;

    const/high16 v2, 0x444e0000    # 824.0f

    const v4, 0x4468c000    # 931.0f

    invoke-direct {v11, v5, v2, v7, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v15, Landroid/graphics/RectF;

    const v5, 0x448cc000    # 1126.0f

    invoke-direct {v15, v3, v2, v5, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v7, Landroid/graphics/RectF;

    const v3, 0x448e2000    # 1137.0f

    invoke-direct {v7, v3, v2, v9, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 712
    const/high16 v3, 0x44d10000    # 1672.0f

    const v4, 0x446b4000    # 941.0f

    const/4 v5, 0x1

    move-object v2, v0

    move-object/from16 v16, v7

    move-object v7, v8

    move-object v8, v10

    move-object v9, v11

    move-object v10, v15

    move-object/from16 v11, v16

    invoke-direct/range {v2 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;-><init>(FFZLjava/util/List;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->WIDE_LAYOUT:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    .line 718
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    .line 719
    nop

    .line 720
    new-array v1, v1, [Landroid/graphics/RectF;

    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x41100000    # 9.0f

    const/high16 v4, 0x41200000    # 10.0f

    const v5, 0x43dc8000    # 441.0f

    const/high16 v6, 0x42940000    # 74.0f

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    aput-object v2, v1, v12

    new-instance v2, Landroid/graphics/RectF;

    const v5, 0x43e18000    # 451.0f

    const/high16 v7, 0x445d0000    # 884.0f

    invoke-direct {v2, v5, v4, v7, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    aput-object v2, v1, v13

    new-instance v2, Landroid/graphics/RectF;

    const v5, 0x445f8000    # 894.0f

    const v7, 0x44a6a000    # 1333.0f

    invoke-direct {v2, v5, v4, v7, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    aput-object v2, v1, v14

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v21

    .line 721
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v2, 0x42a80000    # 84.0f

    const/high16 v5, 0x42e20000    # 113.0f

    invoke-direct {v1, v3, v2, v7, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v2, Landroid/graphics/RectF;

    const v3, 0x44846000    # 1059.0f

    const/high16 v5, 0x42f20000    # 121.0f

    const v6, 0x44a68000    # 1332.0f

    invoke-direct {v2, v4, v5, v6, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 722
    new-instance v3, Landroid/graphics/RectF;

    const v5, 0x4485c000    # 1070.0f

    const/high16 v7, 0x437d0000    # 253.0f

    const v8, 0x44912000    # 1161.0f

    invoke-direct {v3, v4, v5, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v4, Landroid/graphics/RectF;

    const v7, 0x43838000    # 263.0f

    const v9, 0x444e8000    # 826.0f

    invoke-direct {v4, v7, v5, v9, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v7, Landroid/graphics/RectF;

    const v9, 0x4450c000    # 835.0f

    invoke-direct {v7, v9, v5, v6, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 718
    const v18, 0x44a7e000    # 1343.0f

    const v19, 0x44926000    # 1171.0f

    const/16 v20, 0x0

    move-object/from16 v17, v0

    move-object/from16 v22, v1

    move-object/from16 v23, v2

    move-object/from16 v24, v3

    move-object/from16 v25, v4

    move-object/from16 v26, v7

    invoke-direct/range {v17 .. v26}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;-><init>(FFZLjava/util/List;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->COMPACT_LAYOUT:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;Landroid/view/View;Lkotlin/jvm/functions/Function0;)V
    .locals 16
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "game"    # Lcom/chimeragaming/pixelnavigator/GameProfile;
    .param p3, "mapView"    # Landroid/view/View;
    .param p4, "onHub"    # Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/chimeragaming/pixelnavigator/GameProfile;",
            "Landroid/view/View;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    const-string v5, "context"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "game"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "mapView"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "onHub"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 40
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 46
    instance-of v5, v3, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;

    if-eqz v5, :cond_0

    move-object v5, v3

    check-cast v5, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->telemetrySource:Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;

    .line 47
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getCategoryId()Ljava/lang/String;

    move-result-object v5

    const-string v7, "pokemon"

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v5, :cond_1

    move v5, v8

    goto :goto_1

    :cond_1
    move v5, v7

    :goto_1
    iput-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hasNationalDex:Z

    .line 48
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v9, Lcom/chimeragaming/pixelnavigator/R$drawable;->hud_frame_top_16_9:I

    invoke-static {v5, v9}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->topFrame:Landroid/graphics/Bitmap;

    .line 49
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v9, Lcom/chimeragaming/pixelnavigator/R$drawable;->hud_frame_bottom_31_27:I

    invoke-static {v5, v9}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->bottomFrame:Landroid/graphics/Bitmap;

    .line 50
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v8}, Landroid/graphics/Paint;-><init>(I)V

    .line 727
    move-object v9, v5

    .local v9, "$this$artworkPaint_u24lambda_u240":Landroid/graphics/Paint;
    const/4 v10, 0x0

    .line 50
    .local v10, "$i$a$-apply-CompanionHudView$artworkPaint$1":I
    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .end local v9    # "$this$artworkPaint_u24lambda_u240":Landroid/graphics/Paint;
    .end local v10    # "$i$a$-apply-CompanionHudView$artworkPaint$1":I
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artworkPaint:Landroid/graphics/Paint;

    .line 51
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    .line 52
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    .line 59
    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda0;

    invoke-direct {v5, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;)V

    invoke-static {v5}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v5

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->badgeArtwork$delegate:Lkotlin/Lazy;

    .line 78
    new-instance v5, Landroid/graphics/ColorMatrix;

    invoke-direct {v5}, Landroid/graphics/ColorMatrix;-><init>()V

    .line 727
    move-object v9, v5

    .local v9, "$this$unearnedBadgeFilter_u24lambda_u244":Landroid/graphics/ColorMatrix;
    const/4 v10, 0x0

    .line 78
    .local v10, "$i$a$-apply-CompanionHudView$unearnedBadgeFilter$1":I
    const/4 v11, 0x0

    invoke-virtual {v9, v11}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .end local v9    # "$this$unearnedBadgeFilter_u24lambda_u244":Landroid/graphics/ColorMatrix;
    .end local v10    # "$i$a$-apply-CompanionHudView$unearnedBadgeFilter$1":I
    new-instance v9, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v9, v5}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    iput-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->unearnedBadgeFilter:Landroid/graphics/ColorMatrixColorFilter;

    .line 80
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    move-object v9, v5

    .local v9, "$this$mapPage_u24lambda_u245":Landroid/widget/FrameLayout;
    const/4 v10, 0x0

    .line 81
    .local v10, "$i$a$-apply-CompanionHudView$mapPage$1":I
    const/4 v11, 0x5

    const/16 v12, 0xa

    const/16 v13, 0x8

    invoke-static {v11, v13, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 82
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v11, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast v11, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v9, v3, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    nop

    .line 80
    .end local v9    # "$this$mapPage_u24lambda_u245":Landroid/widget/FrameLayout;
    .end local v10    # "$i$a$-apply-CompanionHudView$mapPage$1":I
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->mapPage:Landroid/widget/FrameLayout;

    .line 84
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->buildQuestPage()Landroid/view/View;

    move-result-object v5

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->questPage:Landroid/view/View;

    .line 85
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->buildSettingsPage()Landroid/view/View;

    move-result-object v5

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingsPage:Landroid/view/View;

    .line 86
    iget-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hasNationalDex:Z

    if-eqz v5, :cond_2

    new-instance v5, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-direct {v5, v1, v9}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;-><init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;)V

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    :goto_2
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dexPage:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    .line 87
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    move-object v9, v5

    .local v9, "$this$content_u24lambda_u247":Landroid/widget/FrameLayout;
    const/4 v10, 0x0

    .line 88
    .local v10, "$i$a$-apply-CompanionHudView$content$1":I
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->mapPage:Landroid/widget/FrameLayout;

    check-cast v11, Landroid/view/View;

    new-instance v14, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v14, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast v14, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v9, v11, v14}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->questPage:Landroid/view/View;

    new-instance v14, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v14, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast v14, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v9, v11, v14}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingsPage:Landroid/view/View;

    new-instance v14, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v14, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast v14, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v9, v11, v14}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 91
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dexPage:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    if-eqz v11, :cond_3

    .line 727
    .local v11, "it":Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;
    const/4 v14, 0x0

    .line 91
    .local v14, "$i$a$-let-CompanionHudView$content$1$1":I
    move-object v15, v11

    check-cast v15, Landroid/view/View;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v9, v15, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    .end local v11    # "it":Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;
    .end local v14    # "$i$a$-let-CompanionHudView$content$1$1":I
    :cond_3
    nop

    .line 87
    .end local v9    # "$this$content_u24lambda_u247":Landroid/widget/FrameLayout;
    .end local v10    # "$i$a$-apply-CompanionHudView$content$1":I
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->content:Landroid/widget/FrameLayout;

    .line 93
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 727
    move-object v6, v5

    .local v6, "$this$questsHit_u24lambda_u249":Landroid/view/View;
    const/4 v9, 0x0

    .line 93
    .local v9, "$i$a$-apply-CompanionHudView$questsHit$1":I
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda1;

    invoke-direct {v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;)V

    invoke-virtual {v6, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .end local v6    # "$this$questsHit_u24lambda_u249":Landroid/view/View;
    .end local v9    # "$i$a$-apply-CompanionHudView$questsHit$1":I
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->questsHit:Landroid/view/View;

    .line 94
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 727
    move-object v6, v5

    .local v6, "$this$mapHit_u24lambda_u2411":Landroid/view/View;
    const/4 v9, 0x0

    .line 94
    .local v9, "$i$a$-apply-CompanionHudView$mapHit$1":I
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda2;

    invoke-direct {v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;)V

    invoke-virtual {v6, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .end local v6    # "$this$mapHit_u24lambda_u2411":Landroid/view/View;
    .end local v9    # "$i$a$-apply-CompanionHudView$mapHit$1":I
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->mapHit:Landroid/view/View;

    .line 95
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 727
    move-object v6, v5

    .local v6, "$this$settingsHit_u24lambda_u2413":Landroid/view/View;
    const/4 v9, 0x0

    .line 95
    .local v9, "$i$a$-apply-CompanionHudView$settingsHit$1":I
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda3;

    invoke-direct {v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;)V

    invoke-virtual {v6, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .end local v6    # "$this$settingsHit_u24lambda_u2413":Landroid/view/View;
    .end local v9    # "$i$a$-apply-CompanionHudView$settingsHit$1":I
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingsHit:Landroid/view/View;

    .line 96
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    move-object v6, v5

    .local v6, "$this$dexHit_u24lambda_u2415":Landroid/view/View;
    const/4 v9, 0x0

    .line 97
    .local v9, "$i$a$-apply-CompanionHudView$dexHit$1":I
    iget-boolean v10, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hasNationalDex:Z

    if-eqz v10, :cond_4

    move v13, v7

    :cond_4
    invoke-virtual {v6, v13}, Landroid/view/View;->setVisibility(I)V

    .line 98
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda4;

    invoke-direct {v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;)V

    invoke-virtual {v6, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    nop

    .line 96
    .end local v6    # "$this$dexHit_u24lambda_u2415":Landroid/view/View;
    .end local v9    # "$i$a$-apply-CompanionHudView$dexHit$1":I
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dexHit:Landroid/view/View;

    .line 100
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    move-object v6, v5

    .local v6, "$this$hubHit_u24lambda_u2418":Landroid/view/View;
    const/4 v9, 0x0

    .line 101
    .local v9, "$i$a$-apply-CompanionHudView$hubHit$1":I
    invoke-virtual {v6, v8}, Landroid/view/View;->setClickable(Z)V

    .line 102
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda5;

    invoke-direct {v10, v4}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda5;-><init>(Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {v6, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda6;

    invoke-direct {v10, v6}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda6;-><init>(Landroid/view/View;)V

    invoke-virtual {v6, v10}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 107
    nop

    .line 100
    .end local v6    # "$this$hubHit_u24lambda_u2418":Landroid/view/View;
    .end local v9    # "$i$a$-apply-CompanionHudView$hubHit$1":I
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hubHit:Landroid/view/View;

    .line 109
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->contentRect:Landroid/graphics/Rect;

    .line 110
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->questsRect:Landroid/graphics/Rect;

    .line 111
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->mapRect:Landroid/graphics/Rect;

    .line 112
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingsRect:Landroid/graphics/Rect;

    .line 113
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dexRect:Landroid/graphics/Rect;

    .line 114
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hubRect:Landroid/graphics/Rect;

    .line 115
    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->WIDE_LAYOUT:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    .line 118
    const/high16 v5, 0x3f800000    # 1.0f

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artScale:F

    .line 119
    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->MAP:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->activeTab:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    .line 121
    nop

    .line 122
    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->setWillNotDraw(Z)V

    .line 123
    const/high16 v5, -0x1000000

    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->setBackgroundColor(I)V

    .line 124
    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->setClipChildren(Z)V

    .line 125
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->telemetrySource:Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;

    if-eqz v5, :cond_5

    invoke-interface {v5, v8}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;->setHudEmbedded(Z)V

    .line 126
    :cond_5
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->content:Landroid/widget/FrameLayout;

    check-cast v5, Landroid/view/View;

    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->addView(Landroid/view/View;)V

    .line 127
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->questsHit:Landroid/view/View;

    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->addView(Landroid/view/View;)V

    .line 128
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->mapHit:Landroid/view/View;

    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->addView(Landroid/view/View;)V

    .line 129
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingsHit:Landroid/view/View;

    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->addView(Landroid/view/View;)V

    .line 130
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dexHit:Landroid/view/View;

    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->addView(Landroid/view/View;)V

    .line 131
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hubHit:Landroid/view/View;

    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->addView(Landroid/view/View;)V

    .line 132
    instance-of v5, v3, Lcom/chimeragaming/pixelnavigator/ui/BattleDexNavigationSource;

    if-eqz v5, :cond_6

    move-object v6, v3

    check-cast v6, Lcom/chimeragaming/pixelnavigator/ui/BattleDexNavigationSource;

    goto :goto_3

    :cond_6
    const/4 v6, 0x0

    :goto_3
    if-eqz v6, :cond_7

    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda7;

    invoke-direct {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda7;-><init>(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;)V

    invoke-interface {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexNavigationSource;->setOnBattleDexSpeciesSelected(Lkotlin/jvm/functions/Function1;)V

    .line 135
    :cond_7
    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->MAP:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->showTab(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;)V

    .line 136
    nop

    .line 38
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->install(Landroid/view/View;)V

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->install(Landroid/view/View;Landroid/view/View;)V

    const-string v5, "Tracker opened"

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->gameEvent(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static final _init_$lambda$19(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;I)Lkotlin/Unit;
    .locals 3
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;
    .param p1, "speciesId"    # I

    .line 133
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dexPage:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->showSpecies(I)Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    if-eqz v1, :cond_1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->DEX:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->showTab(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;)V

    .line 134
    :cond_1
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public static final synthetic access$getGame$p(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;)Lcom/chimeragaming/pixelnavigator/GameProfile;
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;

    .line 38
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    return-object v0
.end method

.method public static final synthetic access$getTelemetrySource$p(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;)Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;

    .line 38
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->telemetrySource:Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;

    return-object v0
.end method

.method private final artPx(F)F
    .locals 1
    .param p1, "value"    # F

    .line 688
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artScale:F

    mul-float/2addr v0, p1

    return v0
.end method

.method private final artRect(FFFF)Landroid/graphics/RectF;
    .locals 6
    .param p1, "left"    # F
    .param p2, "top"    # F
    .param p3, "right"    # F
    .param p4, "bottom"    # F

    .line 684
    new-instance v0, Landroid/graphics/RectF;

    .line 685
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artLeft:F

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artScale:F

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artTop:F

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artScale:F

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    .line 686
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artLeft:F

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artScale:F

    mul-float/2addr v4, p3

    add-float/2addr v3, v4

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artTop:F

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artScale:F

    mul-float/2addr v5, p4

    add-float/2addr v4, v5

    .line 684
    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 687
    return-object v0
.end method

.method private final artRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 4
    .param p1, "rect"    # Landroid/graphics/RectF;

    .line 675
    iget v0, p1, Landroid/graphics/RectF;->left:F

    iget v1, p1, Landroid/graphics/RectF;->top:F

    iget v2, p1, Landroid/graphics/RectF;->right:F

    iget v3, p1, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artRect(FFFF)Landroid/graphics/RectF;

    move-result-object v0

    return-object v0
.end method

.method private static final badgeArtwork_delegate$lambda$3(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;)Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;
    .locals 23
    .param p0, "$context"    # Landroid/content/Context;
    .param p1, "this$0"    # Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;

    .line 60
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    move-result-object v3

    .line 61
    .local v3, "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "games/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/hud/badges.png"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "hud/badges.png"

    invoke-virtual {v0, v1, v3, v5, v4}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 62
    const/4 v4, 0x0

    if-eqz v0, :cond_a

    .line 61
    move-object v5, v0

    check-cast v5, Ljava/io/Closeable;

    .line 62
    :try_start_0
    move-object v0, v5

    check-cast v0, Ljava/io/InputStream;

    .line 727
    .local v0, "p0":Ljava/io/InputStream;
    const/4 v6, 0x0

    .local v6, "$i$a$-use-CompanionHudView$badgeArtwork$2$bitmap$1":I
    const/4 v7, 0x0

    .line 62
    .local v7, "$i$f$badgeArtwork_delegate$lambda$3$stub_for_inlining":I
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "p0":Ljava/io/InputStream;
    .end local v6    # "$i$a$-use-CompanionHudView$badgeArtwork$2$bitmap$1":I
    .end local v7    # "$i$f$badgeArtwork_delegate$lambda$3$stub_for_inlining":I
    invoke-static {v5, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 61
    if-eqz v8, :cond_a

    move-object v0, v8

    .line 64
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getBadgeCount()I

    move-result v5

    if-lez v5, :cond_9

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-lez v5, :cond_9

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getBadgeCount()I

    move-result v6

    rem-int/2addr v5, v6

    if-eqz v5, :cond_0

    goto/16 :goto_5

    .line 67
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getBadgeCount()I

    move-result v5

    div-int/2addr v4, v5

    .line 68
    .local v4, "cellWidth":I
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    mul-int/2addr v5, v6

    new-array v5, v5, [I

    .line 69
    .local v5, "pixels":[I
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v16

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v9, v0

    move-object v10, v5

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 70
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getBadgeCount()I

    move-result v6

    new-array v7, v6, [Z

    const/4 v8, 0x0

    move v9, v8

    :goto_0
    if-ge v9, v6, :cond_8

    .line 71
    mul-int v10, v9, v4

    .line 72
    .local v10, "startX":I
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    invoke-static {v8, v11}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v11

    check-cast v11, Ljava/lang/Iterable;

    .local v11, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 751
    .local v12, "$i$f$any":I
    instance-of v13, v11, Ljava/util/Collection;

    if-eqz v13, :cond_1

    move-object v13, v11

    check-cast v13, Ljava/util/Collection;

    invoke-interface {v13}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_1

    move/from16 v18, v8

    goto/16 :goto_4

    .line 752
    :cond_1
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_7

    move-object v14, v13

    check-cast v14, Lkotlin/collections/IntIterator;

    invoke-virtual {v14}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v14

    .local v14, "element$iv":I
    move v15, v14

    .local v15, "y":I
    const/16 v16, 0x0

    .line 73
    .local v16, "$i$a$-any-CompanionHudView$badgeArtwork$2$occupied$1$1":I
    add-int v8, v10, v4

    invoke-static {v10, v8}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$any$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 753
    .local v17, "$i$f$any":I
    instance-of v1, v8, Ljava/util/Collection;

    const/16 v18, 0x1

    if-eqz v1, :cond_2

    move-object v1, v8

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    goto :goto_3

    .line 754
    :cond_2
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_5

    move-object/from16 v19, v1

    check-cast v19, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v19 .. v19}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v19

    .local v19, "element$iv":I
    move/from16 v20, v19

    .local v20, "x":I
    const/16 v21, 0x0

    .line 73
    .local v21, "$i$a$-any-CompanionHudView$badgeArtwork$2$occupied$1$1$1":I
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v22

    mul-int v22, v22, v15

    add-int v22, v22, v20

    aget v22, v5, v22

    invoke-static/range {v22 .. v22}, Landroid/graphics/Color;->alpha(I)I

    move-result v22

    if-eqz v22, :cond_4

    move/from16 v20, v18

    goto :goto_2

    :cond_4
    const/16 v20, 0x0

    .line 754
    .end local v20    # "x":I
    .end local v21    # "$i$a$-any-CompanionHudView$badgeArtwork$2$occupied$1$1$1":I
    :goto_2
    if-eqz v20, :cond_3

    move/from16 v1, v18

    goto :goto_3

    .line 755
    .end local v19    # "element$iv":I
    :cond_5
    const/4 v1, 0x0

    .line 73
    .end local v8    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$any":I
    :goto_3
    nop

    .line 752
    .end local v15    # "y":I
    .end local v16    # "$i$a$-any-CompanionHudView$badgeArtwork$2$occupied$1$1":I
    if-eqz v1, :cond_6

    goto :goto_4

    :cond_6
    const/4 v8, 0x0

    move-object/from16 v1, p0

    goto :goto_1

    .line 756
    .end local v14    # "element$iv":I
    :cond_7
    const/16 v18, 0x0

    .end local v11    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$any":I
    :goto_4
    nop

    .end local v10    # "startX":I
    aput-boolean v18, v7, v9

    .line 70
    add-int/lit8 v9, v9, 0x1

    const/4 v8, 0x0

    move-object/from16 v1, p0

    goto/16 :goto_0

    :cond_8
    move-object v1, v7

    .line 76
    .local v1, "occupied":[Z
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;

    invoke-direct {v6, v0, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;-><init>(Landroid/graphics/Bitmap;I[Z)V

    return-object v6

    .line 65
    .end local v1    # "occupied":[Z
    .end local v4    # "cellWidth":I
    .end local v5    # "pixels":[I
    :cond_9
    :goto_5
    return-object v4

    .line 62
    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local v3    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "this$0":Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local v3    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "this$0":Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;
    :catchall_1
    move-exception v0

    move-object v4, v0

    invoke-static {v5, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4

    .line 63
    :cond_a
    return-object v4
.end method

.method private final badgeLayoutBounds()Landroid/graphics/RectF;
    .locals 1

    .line 681
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getBadges()Landroid/graphics/RectF;

    move-result-object v0

    return-object v0
.end method

.method private final badgeRowCount(I)I
    .locals 2
    .param p1, "count"    # I

    .line 678
    add-int/lit8 v0, p1, 0x7

    div-int/lit8 v0, v0, 0x8

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method static synthetic badgeRowCount$default(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;IILjava/lang/Object;)I
    .locals 0

    .line 677
    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getBadgeCount()I

    move-result p1

    :cond_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->badgeRowCount(I)I

    move-result p0

    return p0
.end method

.method private final buildQuestPage()Landroid/view/View;
    .locals 22

    .line 561
    move-object/from16 v7, p0

    new-instance v8, Landroid/widget/ScrollView;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v8, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    move-object v9, v8

    .local v9, "$this$buildQuestPage_u24lambda_u2437":Landroid/widget/ScrollView;
    const/4 v10, 0x0

    .line 562
    .local v10, "$i$a$-apply-CompanionHudView$buildQuestPage$1":I
    const/16 v0, 0xa

    const/4 v1, 0x6

    const/16 v11, 0x8

    invoke-static {v1, v11, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v9, v0}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 563
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-virtual {v9}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v13, v12

    .local v13, "$this$buildQuestPage_u24lambda_u2437_u24lambda_u2436":Landroid/widget/LinearLayout;
    const/4 v14, 0x0

    .line 564
    .local v14, "$i$a$-apply-CompanionHudView$buildQuestPage$1$1":I
    const/4 v0, 0x1

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 565
    const/16 v1, 0x1c

    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v2

    const/16 v3, 0x16

    invoke-direct {v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v3

    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v4

    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v1

    invoke-virtual {v13, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 566
    const/16 v1, 0x2d

    const/16 v2, 0xcd

    const/16 v3, 0x3a

    invoke-static {v2, v3, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    const-string v2, "QUEST LOG"

    const/high16 v4, 0x41500000    # 13.0f

    invoke-direct {v7, v2, v4, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 567
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41c00000    # 24.0f

    const/4 v15, -0x1

    invoke-direct {v7, v1, v2, v15, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    move-object v2, v1

    .local v2, "$this$buildQuestPage_u24lambda_u2437_u24lambda_u2436_u24lambda_u2431":Landroid/widget/TextView;
    const/4 v4, 0x0

    .line 568
    .local v4, "$i$a$-apply-CompanionHudView$buildQuestPage$1$1$1":I
    const/4 v5, 0x3

    invoke-direct {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v5

    const/16 v6, 0xe

    invoke-direct {v7, v6}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v6

    const/4 v11, 0x0

    invoke-virtual {v2, v11, v5, v11, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 569
    nop

    .line 567
    .end local v2    # "$this$buildQuestPage_u24lambda_u2437_u24lambda_u2436_u24lambda_u2431":Landroid/widget/TextView;
    .end local v4    # "$i$a$-apply-CompanionHudView$buildQuestPage$1$1$1":I
    check-cast v1, Landroid/view/View;

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 570
    new-instance v1, Landroid/view/View;

    invoke-virtual {v13}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 727
    move-object v2, v1

    .local v2, "$this$buildQuestPage_u24lambda_u2437_u24lambda_u2436_u24lambda_u2432":Landroid/view/View;
    const/4 v4, 0x0

    .line 570
    .local v4, "$i$a$-apply-CompanionHudView$buildQuestPage$1$1$2":I
    const/16 v5, 0x48

    const/16 v6, 0x34

    invoke-static {v5, v3, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .end local v2    # "$this$buildQuestPage_u24lambda_u2437_u24lambda_u2436_u24lambda_u2432":Landroid/view/View;
    .end local v4    # "$i$a$-apply-CompanionHudView$buildQuestPage$1$1$2":I
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v3

    invoke-direct {v2, v15, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v13, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 571
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->questEmptyState()Lkotlin/Pair;

    move-result-object v16

    .line 572
    .local v16, "empty":Lkotlin/Pair;
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-virtual {v13}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v5, v6

    .local v5, "$this$buildQuestPage_u24lambda_u2437_u24lambda_u2436_u24lambda_u2435":Landroid/widget/LinearLayout;
    const/16 v17, 0x0

    .line 573
    .local v17, "$i$a$-apply-CompanionHudView$buildQuestPage$1$1$3":I
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 574
    const/16 v4, 0x11

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 575
    const/16 v1, 0x104

    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 576
    invoke-virtual/range {v16 .. v16}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/16 v2, 0xe1

    const/16 v3, 0xe3

    const/16 v11, 0xe0

    invoke-static {v11, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {v7, v1, v3, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    move-object v1, v0

    .local v1, "$this$buildQuestPage_u24lambda_u2437_u24lambda_u2436_u24lambda_u2435_u24lambda_u2433":Landroid/widget/TextView;
    const/4 v2, 0x0

    .line 577
    .local v2, "$i$a$-apply-CompanionHudView$buildQuestPage$1$1$3$1":I
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 578
    nop

    .line 576
    .end local v1    # "$this$buildQuestPage_u24lambda_u2437_u24lambda_u2436_u24lambda_u2435_u24lambda_u2433":Landroid/widget/TextView;
    .end local v2    # "$i$a$-apply-CompanionHudView$buildQuestPage$1$1$3$1":I
    check-cast v0, Landroid/view/View;

    .line 578
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v1, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    .line 576
    invoke-virtual {v5, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 579
    invoke-virtual/range {v16 .. v16}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    const/16 v0, 0x93

    const/16 v2, 0x98

    const/16 v3, 0x8f

    invoke-static {v3, v0, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const/16 v18, 0x8

    const/16 v19, 0x0

    const/high16 v2, 0x41700000    # 15.0f

    const/16 v20, 0x0

    move-object/from16 v0, p0

    move v11, v4

    move/from16 v4, v20

    move-object/from16 v21, v5

    .end local v5    # "$this$buildQuestPage_u24lambda_u2437_u24lambda_u2436_u24lambda_u2435":Landroid/widget/LinearLayout;
    .local v21, "$this$buildQuestPage_u24lambda_u2437_u24lambda_u2436_u24lambda_u2435":Landroid/widget/LinearLayout;
    move/from16 v5, v18

    move-object/from16 v18, v6

    move-object/from16 v6, v19

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->text$default(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Ljava/lang/String;FIZILjava/lang/Object;)Landroid/widget/TextView;

    move-result-object v0

    move-object v1, v0

    .local v1, "$this$buildQuestPage_u24lambda_u2437_u24lambda_u2436_u24lambda_u2435_u24lambda_u2434":Landroid/widget/TextView;
    const/4 v2, 0x0

    .line 580
    .local v2, "$i$a$-apply-CompanionHudView$buildQuestPage$1$1$3$2":I
    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 581
    const/16 v3, 0xc

    invoke-direct {v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v5

    invoke-direct {v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v3

    const/4 v6, 0x0

    invoke-virtual {v1, v4, v5, v3, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 582
    nop

    .line 579
    .end local v1    # "$this$buildQuestPage_u24lambda_u2437_u24lambda_u2436_u24lambda_u2435_u24lambda_u2434":Landroid/widget/TextView;
    .end local v2    # "$i$a$-apply-CompanionHudView$buildQuestPage$1$1$3$2":I
    check-cast v0, Landroid/view/View;

    .line 582
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v15, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    .line 579
    move-object/from16 v3, v21

    .end local v21    # "$this$buildQuestPage_u24lambda_u2437_u24lambda_u2436_u24lambda_u2435":Landroid/widget/LinearLayout;
    .local v3, "$this$buildQuestPage_u24lambda_u2437_u24lambda_u2436_u24lambda_u2435":Landroid/widget/LinearLayout;
    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 583
    nop

    .line 572
    .end local v3    # "$this$buildQuestPage_u24lambda_u2437_u24lambda_u2436_u24lambda_u2435":Landroid/widget/LinearLayout;
    .end local v17    # "$i$a$-apply-CompanionHudView$buildQuestPage$1$1$3":I
    move-object/from16 v6, v18

    check-cast v6, Landroid/view/View;

    .line 583
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v15, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    .line 572
    invoke-virtual {v13, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 584
    nop

    .line 563
    .end local v13    # "$this$buildQuestPage_u24lambda_u2437_u24lambda_u2436":Landroid/widget/LinearLayout;
    .end local v14    # "$i$a$-apply-CompanionHudView$buildQuestPage$1$1":I
    .end local v16    # "empty":Lkotlin/Pair;
    check-cast v12, Landroid/view/View;

    invoke-virtual {v9, v12}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 585
    nop

    .line 561
    .end local v9    # "$this$buildQuestPage_u24lambda_u2437":Landroid/widget/ScrollView;
    .end local v10    # "$i$a$-apply-CompanionHudView$buildQuestPage$1":I
    check-cast v8, Landroid/view/View;

    .line 585
    return-object v8
.end method

.method private final buildSettingsPage()Landroid/view/View;
    .locals 18

    .line 595
    move-object/from16 v7, p0

    new-instance v8, Landroid/widget/ScrollView;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v8, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    move-object v9, v8

    .local v9, "$this$buildSettingsPage_u24lambda_u2444":Landroid/widget/ScrollView;
    const/4 v10, 0x0

    .line 596
    .local v10, "$i$a$-apply-CompanionHudView$buildSettingsPage$1":I
    const/16 v0, 0xb

    const/16 v1, 0xd

    const/16 v11, 0x8

    invoke-static {v11, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v9, v0}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 597
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-virtual {v9}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v13, v12

    .local v13, "$this$buildSettingsPage_u24lambda_u2444_u24lambda_u2443":Landroid/widget/LinearLayout;
    const/4 v14, 0x0

    .line 598
    .local v14, "$i$a$-apply-CompanionHudView$buildSettingsPage$1$1":I
    const/4 v0, 0x1

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 599
    const/16 v1, 0x26

    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v2

    const/16 v3, 0x18

    invoke-direct {v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v4

    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v1

    const/16 v5, 0x1e

    invoke-direct {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v5

    invoke-virtual {v13, v2, v4, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 600
    const/high16 v1, 0x41c80000    # 25.0f

    const/4 v2, -0x1

    const-string v4, "Companion Settings"

    invoke-direct {v7, v4, v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 601
    invoke-static {v7, v13}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->attach(Landroid/view/View;Landroid/widget/LinearLayout;)V

    const/16 v1, 0xe1

    const/16 v2, 0x46

    const/16 v4, 0x37

    invoke-static {v1, v2, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    const-string v6, "Map visibility"

    const/high16 v15, 0x41500000    # 13.0f

    invoke-direct {v7, v6, v15, v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 727
    move-object v6, v5

    .local v6, "$this$buildSettingsPage_u24lambda_u2444_u24lambda_u2443_u24lambda_u2438":Landroid/widget/TextView;
    const/16 v16, 0x0

    .line 601
    .local v16, "$i$a$-apply-CompanionHudView$buildSettingsPage$1$1$1":I
    invoke-direct {v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v11

    const/4 v3, 0x6

    invoke-direct {v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v15

    const/4 v3, 0x0

    invoke-virtual {v6, v3, v11, v3, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .end local v6    # "$this$buildSettingsPage_u24lambda_u2444_u24lambda_u2443_u24lambda_u2438":Landroid/widget/TextView;
    .end local v16    # "$i$a$-apply-CompanionHudView$buildSettingsPage$1$1$1":I
    check-cast v5, Landroid/view/View;

    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 602
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->gameMapViewDropdown()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v5, p0
    invoke-static {v5, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3MapStyle;->attach(Ljava/lang/Object;Landroid/widget/LinearLayout;)V
    invoke-static {v5, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle;->attach(Ljava/lang/Object;Landroid/widget/LinearLayout;)V
    invoke-static {v5, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings;->attach(Ljava/lang/Object;Landroid/widget/LinearLayout;)V
    invoke-static {v5, v13}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBnMarkerStyle;->attach(Ljava/lang/Object;Landroid/widget/LinearLayout;)V

    .line 603
    const-string v5, "Hidden items"

    const-string v6, "show_hidden_items"

    invoke-direct {v7, v5, v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingSwitch(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/Switch;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 604
    const-string v5, "Pickup items and TMs"

    const-string v6, "show_pickup_items"

    invoke-direct {v7, v5, v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingSwitch(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/Switch;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 605
    const-string v5, "Quest items"

    const-string v6, "show_quest_items"

    invoke-direct {v7, v5, v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingSwitch(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/Switch;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 606
    const-string v5, "Wild encounters"

    const-string v6, "show_wild_encounters"

    invoke-direct {v7, v5, v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingSwitch(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/Switch;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 607
    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getShinyStarter()Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;

    move-result-object v5

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/ShinyStarterSupport;->getSettingLabel()Ljava/lang/String;

    move-result-object v5

    const-string v6, "Game options"

    if-eqz v5, :cond_1

    .local v5, "label":Ljava/lang/String;
    const/4 v11, 0x0

    .line 608
    .local v11, "$i$a$-let-CompanionHudView$buildSettingsPage$1$1$2":I
    invoke-static {v1, v2, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v15

    const/high16 v1, 0x41500000    # 13.0f

    invoke-direct {v7, v6, v1, v15, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v15

    .line 727
    move-object v1, v15

    .local v1, "$this$buildSettingsPage_u24lambda_u2444_u24lambda_u2443_u24lambda_u2440_u24lambda_u2439":Landroid/widget/TextView;
    const/16 v17, 0x0

    .line 608
    .local v17, "$i$a$-apply-CompanionHudView$buildSettingsPage$1$1$2$1":I
    const/16 v0, 0x18

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v2

    const/4 v0, 0x6

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v4

    invoke-virtual {v1, v3, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .end local v1    # "$this$buildSettingsPage_u24lambda_u2444_u24lambda_u2443_u24lambda_u2440_u24lambda_u2439":Landroid/widget/TextView;
    .end local v17    # "$i$a$-apply-CompanionHudView$buildSettingsPage$1$1$2$1":I
    check-cast v15, Landroid/view/View;

    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 609
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pokemon_odyssey"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Shiny starters + max IVs"

    goto :goto_0

    :cond_0
    move-object v0, v5

    .line 610
    .local v0, "gameLabel":Ljava/lang/String;
    :goto_0
    # Match TRE's default-on shiny starter poller without changing other games.
    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;
    move-result-object v3
    const-string v1, "pokemon_team_rocket_edition_dragonsden"
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3

    const-string v1, "force_shiny_starter"

    invoke-direct {v7, v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->gameSettingSwitch(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/Switch;

    move-result-object v1

    const/4 v3, 0x0

    check-cast v1, Landroid/view/View;

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 611
    nop

    .line 607
    .end local v0    # "gameLabel":Ljava/lang/String;
    .end local v5    # "label":Ljava/lang/String;
    .end local v11    # "$i$a$-let-CompanionHudView$buildSettingsPage$1$1$2":I
    nop

    .line 612
    :cond_1
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "breath_of_fire_iii"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 613
    const/16 v0, 0xe1

    const/16 v1, 0x46

    const/16 v2, 0x37

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    const/4 v1, 0x1

    const/high16 v2, 0x41500000    # 13.0f

    invoke-direct {v7, v6, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 727
    move-object v1, v0

    .local v1, "$this$buildSettingsPage_u24lambda_u2444_u24lambda_u2443_u24lambda_u2441":Landroid/widget/TextView;
    const/4 v2, 0x0

    .line 613
    .local v2, "$i$a$-apply-CompanionHudView$buildSettingsPage$1$1$3":I
    const/16 v4, 0x18

    invoke-direct {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v4

    const/4 v5, 0x6

    invoke-direct {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v5

    invoke-virtual {v1, v3, v4, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .end local v1    # "$this$buildSettingsPage_u24lambda_u2444_u24lambda_u2443_u24lambda_u2441":Landroid/widget/TextView;
    .end local v2    # "$i$a$-apply-CompanionHudView$buildSettingsPage$1$1$3":I
    check-cast v0, Landroid/view/View;

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 614
    const-string v0, "Increase max damage to 32,767"

    const-string v1, "bof3_increase_max_damage"

    invoke-direct {v7, v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->gameSettingSwitch(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/Switch;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 615
    const/16 v0, 0x93

    const/16 v1, 0x98

    const/16 v2, 0x8f

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    const/16 v5, 0x8

    const/4 v6, 0x0

    const-string v1, "Launches the matching (32767 Damage) patched disc beside the selected original."

    const/high16 v2, 0x41500000    # 13.0f

    const/4 v11, 0x0

    move-object/from16 v0, p0

    move v15, v3

    move v3, v4

    move v4, v11

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->text$default(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Ljava/lang/String;FIZILjava/lang/Object;)Landroid/widget/TextView;

    move-result-object v0

    move-object v1, v0

    .local v1, "$this$buildSettingsPage_u24lambda_u2444_u24lambda_u2443_u24lambda_u2442":Landroid/widget/TextView;
    const/4 v2, 0x0

    .line 616
    .local v2, "$i$a$-apply-CompanionHudView$buildSettingsPage$1$1$4":I
    const/16 v3, 0x8

    invoke-direct {v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v4

    invoke-direct {v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v3

    const/16 v5, 0xc

    invoke-direct {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v5

    invoke-virtual {v1, v4, v15, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 617
    nop

    .line 615
    .end local v1    # "$this$buildSettingsPage_u24lambda_u2444_u24lambda_u2443_u24lambda_u2442":Landroid/widget/TextView;
    .end local v2    # "$i$a$-apply-CompanionHudView$buildSettingsPage$1$1$4":I
    check-cast v0, Landroid/view/View;

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 619
    :cond_2
    nop

    .line 597
    .end local v13    # "$this$buildSettingsPage_u24lambda_u2444_u24lambda_u2443":Landroid/widget/LinearLayout;
    .end local v14    # "$i$a$-apply-CompanionHudView$buildSettingsPage$1$1":I
    check-cast v12, Landroid/view/View;

    invoke-virtual {v9, v12}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 620
    nop

    .line 595
    .end local v9    # "$this$buildSettingsPage_u24lambda_u2444":Landroid/widget/ScrollView;
    .end local v10    # "$i$a$-apply-CompanionHudView$buildSettingsPage$1":I
    check-cast v8, Landroid/view/View;

    .line 620
    return-object v8
.end method

.method private final calculateGeometry(II)V
    .locals 10
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 506
    int-to-float v0, p1

    int-to-float v1, p2

    div-float/2addr v0, v1

    const v1, 0x3fb9999a    # 1.45f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->WIDE_LAYOUT:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->COMPACT_LAYOUT:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    :goto_0
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    .line 507
    int-to-float v0, p1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getWidth()F

    move-result v1

    div-float/2addr v0, v1

    int-to-float v1, p2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getHeight()F

    move-result v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artScale:F

    .line 508
    int-to-float v0, p1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getWidth()F

    move-result v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artScale:F

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artLeft:F

    .line 509
    int-to-float v0, p2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getHeight()F

    move-result v2

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artScale:F

    mul-float/2addr v2, v3

    sub-float/2addr v0, v2

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artTop:F

    .line 510
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getCategoryId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pokemon"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/high16 v2, 0x41200000    # 10.0f

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getWide()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Landroid/graphics/RectF;

    .line 511
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getContent()Landroid/graphics/RectF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/RectF;->left:F

    .line 512
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getContent()Landroid/graphics/RectF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/RectF;->top:F

    .line 513
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getContent()Landroid/graphics/RectF;

    move-result-object v5

    iget v5, v5, Landroid/graphics/RectF;->right:F

    .line 514
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getHeight()F

    move-result v6

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getWide()Z

    sub-float/2addr v6, v2

    .line 510
    invoke-direct {v0, v3, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_2

    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getContent()Landroid/graphics/RectF;

    move-result-object v0

    .line 516
    .local v0, "baseContentBounds":Landroid/graphics/RectF;
    :goto_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getCategoryId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    invoke-static {p0, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->badgeRowCount$default(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;IILjava/lang/Object;)I

    move-result v1

    if-le v1, v4, :cond_3

    .line 517
    new-instance v1, Landroid/graphics/RectF;

    .line 518
    iget v5, v0, Landroid/graphics/RectF;->left:F

    .line 519
    iget v6, v0, Landroid/graphics/RectF;->top:F

    .line 520
    iget v7, v0, Landroid/graphics/RectF;->right:F

    .line 521
    iget v8, v0, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->badgeLayoutBounds()Landroid/graphics/RectF;

    move-result-object v9

    iget v9, v9, Landroid/graphics/RectF;->top:F

    sub-float/2addr v9, v2

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 517
    invoke-direct {v1, v5, v6, v7, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_3

    .line 523
    :cond_3
    move-object v1, v0

    .line 516
    :goto_3
    nop

    .line 524
    .local v1, "contentBounds":Landroid/graphics/RectF;
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->contentRect:Landroid/graphics/Rect;

    invoke-direct {p0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->setRect(Landroid/graphics/Rect;Landroid/graphics/RectF;)V

    .line 525
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->navigationBounds()Ljava/util/List;

    move-result-object v2

    .line 526
    .local v2, "nav":Ljava/util/List;
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->questsRect:Landroid/graphics/Rect;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/RectF;

    invoke-direct {p0, v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->setRect(Landroid/graphics/Rect;Landroid/graphics/RectF;)V

    .line 527
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->mapRect:Landroid/graphics/Rect;

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    invoke-direct {p0, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->setRect(Landroid/graphics/Rect;Landroid/graphics/RectF;)V

    .line 528
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingsRect:Landroid/graphics/Rect;

    const/4 v4, 0x2

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    invoke-direct {p0, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->setRect(Landroid/graphics/Rect;Landroid/graphics/RectF;)V

    .line 529
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hasNationalDex:Z

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dexRect:Landroid/graphics/Rect;

    const/4 v4, 0x3

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    invoke-direct {p0, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->setRect(Landroid/graphics/Rect;Landroid/graphics/RectF;)V

    goto :goto_4

    :cond_4
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dexRect:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->setEmpty()V

    .line 530
    :goto_4
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hubRect:Landroid/graphics/Rect;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getHub()Landroid/graphics/RectF;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->setRect(Landroid/graphics/Rect;Landroid/graphics/RectF;)V

    .line 531
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->isCastlevania()Z
    move-result v0
    if-eqz v0, :castlevania_geometry_done
    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->expand(Landroid/view/View;I)V
    :castlevania_geometry_done
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->geometry(Landroid/view/View;)V
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->geometry(Landroid/view/View;II)V
    return-void
.end method

.method private static final dexHit$lambda$15$lambda$14(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Landroid/view/View;)V
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;
    .param p1, "it"    # Landroid/view/View;

    .line 98
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->DEX:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->showTab(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;)V

    return-void
.end method

.method private final dp(I)I
    .locals 2
    .param p1, "value"    # I

    .line 698
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method private final drawBadgePreview(Landroid/graphics/Canvas;IZFFF)V
    .locals 34
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "index"    # I
    .param p3, "earned"    # Z
    .param p4, "cx"    # F
    .param p5, "cy"    # F
    .param p6, "radius"    # F

    .line 372
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p4

    move/from16 v11, p5

    rem-int/lit8 v12, p2, 0x8

    .line 374
    .local v12, "badge":I
    const/16 v0, 0xc2

    const/16 v1, 0xbc

    invoke-static {v0, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v13

    const/16 v0, 0x9d

    const/16 v1, 0xdc

    const/16 v2, 0x44

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v14

    const/16 v0, 0xc3

    const/16 v1, 0x2a

    const/16 v2, 0xef

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v15

    const/16 v0, 0xbe

    const/16 v1, 0x68

    const/16 v7, 0x69

    invoke-static {v7, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v16

    .line 375
    const/16 v0, 0x67

    const/16 v1, 0x8b

    const/16 v2, 0xe2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v17

    .line 374
    nop

    .line 375
    const/16 v0, 0xae

    const/16 v1, 0x48

    const/16 v2, 0xd0

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v18

    .line 374
    nop

    .line 375
    const/16 v0, 0x5b

    const/16 v1, 0x2b

    const/16 v2, 0xe0

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v19

    .line 374
    nop

    .line 375
    const/16 v0, 0xa3

    const/16 v1, 0x5f

    const/16 v2, 0x7e

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v20

    filled-new-array/range {v13 .. v20}, [I

    move-result-object v0

    .line 374
    nop

    .line 373
    move-object v13, v0

    .line 377
    .local v13, "earnedColors":[I
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 378
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    if-eqz p3, :cond_0

    aget v1, v13, v12

    goto :goto_0

    :cond_0
    const/16 v1, 0x29

    const/16 v2, 0x2d

    const/16 v3, 0x25

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 379
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 380
    const-wide v0, 0x400921fb54442d18L    # Math.PI

    const-wide v2, -0x4006de04abbbd2e8L    # -1.5707963267948966

    const v4, 0x3f666666    # 0.9f

    const/4 v5, 0x0

    const v6, 0x3f0ccccd    # 0.55f

    const v14, 0x3e19999a    # 0.15f

    const v15, 0x3f59999a    # 0.85f

    const v16, 0x3e4ccccd    # 0.2f

    const v17, 0x3ee66666    # 0.45f

    const/high16 v18, 0x3f400000    # 0.75f

    const/high16 v19, 0x3e800000    # 0.25f

    packed-switch v12, :pswitch_data_0

    .line 426
    move/from16 v20, v12

    .end local v12    # "badge":I
    .local v20, "badge":I
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    mul-float v1, p6, v4

    sub-float v1, v10, v1

    const v2, 0x3eb33333    # 0.35f

    mul-float v4, p6, v2

    add-float/2addr v4, v11

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 427
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    mul-float v1, p6, v14

    sub-float v1, v10, v1

    sub-float v4, v11, p6

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 428
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    mul-float v1, p6, v19

    add-float/2addr v1, v10

    mul-float v4, p6, v19

    sub-float v4, v11, v4

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 429
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    add-float v1, v10, p6

    mul-float v4, p6, v17

    sub-float v4, v11, v4

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 430
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    const v1, 0x3f0ccccd    # 0.55f

    mul-float v1, v1, p6

    add-float/2addr v1, v10

    mul-float v3, p6, v15

    add-float/2addr v3, v11

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 431
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    mul-float v1, p6, v2

    sub-float v1, v10, v1

    add-float v2, v11, p6

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 432
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    goto/16 :goto_7

    .line 419
    .end local v20    # "badge":I
    .restart local v12    # "badge":I
    :pswitch_0
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    sub-float v1, v11, p6

    invoke-virtual {v0, v10, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 420
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    mul-float v1, p6, v14

    add-float v21, v10, v1

    mul-float v1, p6, v19

    sub-float v22, v11, v1

    add-float v23, v10, p6

    mul-float v1, p6, v19

    sub-float v24, v11, v1

    const v1, 0x3f333333    # 0.7f

    mul-float v1, v1, p6

    add-float v25, v10, v1

    mul-float v1, p6, v17

    add-float v26, v11, v1

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v26}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 421
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    mul-float v1, p6, v17

    add-float v28, v10, v1

    add-float v29, v11, p6

    mul-float v1, p6, v6

    sub-float v30, v10, v1

    add-float v31, v11, p6

    const v1, 0x3f3851ec    # 0.72f

    mul-float v1, v1, p6

    sub-float v32, v10, v1

    const v1, 0x3e99999a    # 0.3f

    mul-float v1, v1, p6

    add-float v33, v11, v1

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v33}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 422
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    mul-float v1, p6, v4

    sub-float v1, v10, v1

    mul-float v2, p6, v16

    sub-float v2, v11, v2

    mul-float v3, p6, v19

    sub-float v3, v10, v3

    mul-float v4, p6, v17

    sub-float v4, v11, v4

    sub-float v6, v11, p6

    move/from16 v5, p4

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 423
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    move/from16 v20, v12

    goto/16 :goto_7

    .line 415
    :pswitch_1
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    const/16 v5, 0xc

    const-wide/16 v14, 0x0

    move-object/from16 v0, p0

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    move/from16 v20, v12

    move v12, v7

    .end local v12    # "badge":I
    .restart local v20    # "badge":I
    move-wide v6, v14

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->regularPolygon(Landroid/graphics/Path;FFFID)V

    .line 416
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    const v1, 0x3ef5c28f    # 0.48f

    mul-float v1, v1, p6

    sget-object v2, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v10, v11, v1, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    goto/16 :goto_7

    .line 409
    .end local v20    # "badge":I
    .restart local v12    # "badge":I
    :pswitch_2
    move/from16 v20, v12

    move v12, v7

    .end local v12    # "badge":I
    .restart local v20    # "badge":I
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    add-float v1, v11, p6

    invoke-virtual {v0, v10, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 410
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    const v7, 0x3f933333    # 1.15f

    mul-float v1, p6, v7

    sub-float v1, v10, v1

    mul-float v2, p6, v19

    add-float/2addr v2, v11

    mul-float v3, p6, v15

    sub-float v3, v10, v3

    mul-float v4, p6, v18

    sub-float v4, v11, v4

    mul-float v5, p6, v14

    sub-float v6, v11, v5

    move/from16 v5, p4

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 411
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    mul-float v1, p6, v15

    add-float/2addr v1, v10

    mul-float v2, p6, v18

    sub-float v2, v11, v2

    mul-float v3, p6, v7

    add-float/2addr v3, v10

    mul-float v4, p6, v19

    add-float/2addr v4, v11

    add-float v6, v11, p6

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 412
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    goto/16 :goto_7

    .line 399
    .end local v20    # "badge":I
    .restart local v12    # "badge":I
    :pswitch_3
    move/from16 v20, v12

    move v12, v7

    .end local v12    # "badge":I
    .restart local v20    # "badge":I
    :goto_1
    const/16 v4, 0xc

    if-ge v5, v4, :cond_3

    move v4, v5

    .local v4, "point":I
    const/4 v7, 0x0

    .line 400
    .local v7, "$i$a$-repeat-CompanionHudView$drawBadgePreview$2":I
    int-to-double v14, v4

    mul-double/2addr v14, v0

    const/4 v12, 0x6

    int-to-double v0, v12

    div-double/2addr v14, v0

    add-double/2addr v14, v2

    .line 401
    .local v14, "angle":D
    rem-int/lit8 v0, v4, 0x2

    if-nez v0, :cond_1

    move/from16 v0, p6

    goto :goto_2

    :cond_1
    mul-float v0, p6, v6

    .line 402
    .local v0, "pointRadius":F
    :goto_2
    move v12, v7

    .end local v7    # "$i$a$-repeat-CompanionHudView$drawBadgePreview$2":I
    .local v12, "$i$a$-repeat-CompanionHudView$drawBadgePreview$2":I
    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, v0

    add-float/2addr v6, v10

    .line 403
    .local v6, "x":F
    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v0

    add-float/2addr v1, v11

    .line 404
    .local v1, "y":F
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    if-nez v4, :cond_2

    invoke-virtual {v2, v6, v1}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_3

    :cond_2
    invoke-virtual {v2, v6, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 405
    :goto_3
    nop

    .line 399
    .end local v0    # "pointRadius":F
    .end local v1    # "y":F
    .end local v4    # "point":I
    .end local v6    # "x":F
    .end local v12    # "$i$a$-repeat-CompanionHudView$drawBadgePreview$2":I
    .end local v14    # "angle":D
    add-int/lit8 v5, v5, 0x1

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    const-wide v2, -0x4006de04abbbd2e8L    # -1.5707963267948966

    const v6, 0x3f0ccccd    # 0.55f

    const/16 v12, 0x69

    goto :goto_1

    .line 406
    :cond_3
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    goto/16 :goto_7

    .line 389
    .end local v20    # "badge":I
    .local v12, "badge":I
    :pswitch_4
    move/from16 v20, v12

    .end local v12    # "badge":I
    .restart local v20    # "badge":I
    :goto_4
    const/16 v0, 0x10

    if-ge v5, v0, :cond_6

    move v0, v5

    .local v0, "point":I
    const/4 v1, 0x0

    .line 390
    .local v1, "$i$a$-repeat-CompanionHudView$drawBadgePreview$1":I
    int-to-double v2, v0

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v6

    const/16 v4, 0x8

    int-to-double v14, v4

    div-double/2addr v2, v14

    const-wide v14, -0x4006de04abbbd2e8L    # -1.5707963267948966

    add-double/2addr v2, v14

    .line 391
    .local v2, "angle":D
    rem-int/lit8 v4, v0, 0x2

    if-nez v4, :cond_4

    move/from16 v4, p6

    goto :goto_5

    :cond_4
    const v4, 0x3f1eb852    # 0.62f

    mul-float v4, v4, p6

    .line 392
    .local v4, "pointRadius":F
    :goto_5
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, v4

    add-float/2addr v6, v10

    .line 393
    .restart local v6    # "x":F
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v7, v14

    mul-float/2addr v7, v4

    add-float/2addr v7, v11

    .line 394
    .local v7, "y":F
    iget-object v12, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    if-nez v0, :cond_5

    invoke-virtual {v12, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_6

    :cond_5
    invoke-virtual {v12, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 395
    :goto_6
    nop

    .line 389
    .end local v0    # "point":I
    .end local v1    # "$i$a$-repeat-CompanionHudView$drawBadgePreview$1":I
    .end local v2    # "angle":D
    .end local v4    # "pointRadius":F
    .end local v6    # "x":F
    .end local v7    # "y":F
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 396
    :cond_6
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    goto :goto_7

    .line 383
    .end local v20    # "badge":I
    .restart local v12    # "badge":I
    :pswitch_5
    move/from16 v20, v12

    .end local v12    # "badge":I
    .restart local v20    # "badge":I
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    sub-float v1, v11, p6

    invoke-virtual {v0, v10, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 384
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    mul-float v1, p6, v18

    add-float/2addr v1, v10

    mul-float v2, p6, v16

    sub-float v2, v11, v2

    const v7, 0x3f4ccccd    # 0.8f

    mul-float v3, p6, v7

    add-float/2addr v3, v10

    const v12, 0x3ed70a3d    # 0.42f

    mul-float v4, p6, v12

    add-float/2addr v4, v11

    add-float v6, v11, p6

    move/from16 v5, p4

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 385
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    mul-float v1, p6, v7

    sub-float v1, v10, v1

    mul-float v2, p6, v12

    add-float/2addr v2, v11

    mul-float v3, p6, v18

    sub-float v3, v10, v3

    mul-float v4, p6, v16

    sub-float v4, v11, v4

    sub-float v6, v11, p6

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 386
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    goto :goto_7

    .line 381
    .end local v20    # "badge":I
    .restart local v12    # "badge":I
    :pswitch_6
    move/from16 v20, v12

    .end local v12    # "badge":I
    .restart local v20    # "badge":I
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    const/16 v5, 0x8

    const-wide v6, -0x4026de04abbbd2e8L    # -0.39269908169872414

    move-object/from16 v0, p0

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->regularPolygon(Landroid/graphics/Path;FFFID)V

    .line 435
    :goto_7
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 436
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 437
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {v8, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 438
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    if-eqz p3, :cond_7

    const/4 v1, -0x1

    goto :goto_8

    :cond_7
    const/16 v1, 0x64

    const/16 v2, 0x70

    const/16 v3, 0x69

    invoke-static {v1, v3, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    :goto_8
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 439
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 440
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final drawBadges(Landroid/graphics/Canvas;Landroid/graphics/RectF;[Z)V
    .locals 41
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "rect"    # Landroid/graphics/RectF;
    .param p3, "badges"    # [Z

    .line 319
    move-object/from16 v7, p0

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    array-length v0, v9

    const/4 v1, 0x1

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    return-void

    .line 320
    :cond_1
    const/high16 v0, 0x41200000    # 10.0f

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v11

    .line 321
    .local v11, "horizontalPadding":F
    const/high16 v0, 0x40e00000    # 7.0f

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v12

    .line 322
    .local v12, "verticalPadding":F
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v13, 0x40000000    # 2.0f

    mul-float v2, v11, v13

    sub-float v14, v0, v2

    .line 323
    .local v14, "available":F
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v0

    mul-float v2, v12, v13

    sub-float v15, v0, v2

    .line 324
    .local v15, "availableHeight":F
    array-length v0, v9

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->badgeRowCount(I)I

    move-result v6

    .line 325
    .local v6, "rows":I
    array-length v0, v9

    add-int/2addr v0, v6

    sub-int/2addr v0, v1

    div-int/2addr v0, v6

    const/16 v2, 0x8

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 326
    .local v5, "columns":I
    int-to-float v0, v5

    div-float v16, v14, v0

    .line 327
    .local v16, "stepX":F
    int-to-float v0, v6

    div-float v17, v15, v0

    .line 328
    .local v17, "stepY":F
    const v0, 0x3eae147b    # 0.34f

    mul-float v2, v16, v0

    mul-float v0, v0, v17

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v18

    .line 329
    .local v18, "radius":F
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->getBadgeArtwork()Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;

    move-result-object v0

    if-eqz v0, :cond_3

    move-object v2, v0

    .line 727
    .local v2, "it":Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;
    const/4 v3, 0x0

    .line 329
    .local v3, "$i$a$-takeIf-CompanionHudView$drawBadges$artwork$1":I
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->getOccupied()[Z

    move-result-object v1

    array-length v1, v1

    array-length v4, v9

    if-ne v1, v4, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .end local v2    # "it":Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;
    .end local v3    # "$i$a$-takeIf-CompanionHudView$drawBadges$artwork$1":I
    :goto_1
    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    :goto_2
    move-object/from16 v19, v0

    .line 330
    .local v19, "artwork":Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;
    move-object/from16 v4, p3

    .local v4, "$this$forEachIndexed$iv":[Z
    const/16 v21, 0x0

    .line 737
    .local v21, "$i$f$forEachIndexed":I
    const/4 v0, 0x0

    .line 738
    .local v0, "index$iv":I
    array-length v3, v4

    const/4 v2, 0x0

    :goto_3
    if-ge v2, v3, :cond_7

    aget-boolean v22, v4, v2

    .local v22, "item$iv":Z
    add-int/lit8 v23, v0, 0x1

    .local v0, "index":I
    .local v23, "index$iv":I
    move/from16 v24, v22

    .local v24, "earned":Z
    move/from16 v25, v0

    .end local v0    # "index":I
    .local v25, "index":I
    const/16 v26, 0x0

    .line 331
    .local v26, "$i$a$-forEachIndexed-CompanionHudView$drawBadges$1":I
    div-int v1, v25, v5

    .line 332
    .local v1, "row":I
    rem-int v0, v25, v5

    .line 333
    .local v0, "column":I
    array-length v10, v9

    mul-int v28, v1, v5

    sub-int v10, v10, v28

    invoke-static {v5, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 334
    .local v10, "cellsInRow":I
    int-to-float v13, v10

    mul-float v13, v13, v16

    .line 335
    .local v13, "rowWidth":F
    move/from16 v29, v2

    iget v2, v8, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v11

    sub-float v30, v14, v13

    const/high16 v28, 0x40000000    # 2.0f

    div-float v30, v30, v28

    add-float v30, v2, v30

    .line 336
    .local v30, "rowLeft":F
    int-to-float v2, v0

    const/high16 v31, 0x3f000000    # 0.5f

    add-float v2, v2, v31

    mul-float v2, v2, v16

    add-float v32, v30, v2

    .line 337
    .local v32, "cx":F
    iget v2, v8, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, v12

    move/from16 v33, v0

    .end local v0    # "column":I
    .local v33, "column":I
    int-to-float v0, v1

    add-float v0, v0, v31

    mul-float v0, v0, v17

    add-float v31, v2, v0

    .line 338
    .local v31, "cy":F
    if-eqz v19, :cond_6

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->getOccupied()[Z

    move-result-object v0

    aget-boolean v0, v0, v25

    if-eqz v0, :cond_6

    .line 339
    new-instance v0, Landroid/graphics/Rect;

    .line 340
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->getCellWidth()I

    move-result v2

    mul-int v2, v2, v25

    .line 341
    nop

    .line 342
    add-int/lit8 v34, v25, 0x1

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->getCellWidth()I

    move-result v35

    move/from16 v36, v1

    .end local v1    # "row":I
    .local v36, "row":I
    mul-int v1, v34, v35

    .line 343
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v34

    move/from16 v35, v3

    invoke-virtual/range {v34 .. v34}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 339
    const/4 v8, 0x0

    invoke-direct {v0, v2, v8, v1, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 345
    .local v0, "source":Landroid/graphics/Rect;
    const v1, 0x40166666    # 2.35f

    mul-float v1, v1, v18

    .line 349
    .local v1, "size":F
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artworkPaint:Landroid/graphics/Paint;

    if-eqz v24, :cond_4

    const/16 v8, 0xff

    goto :goto_4

    :cond_4
    const/16 v27, 0x20

    move/from16 v8, v27

    :goto_4
    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 350
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artworkPaint:Landroid/graphics/Paint;

    if-eqz v24, :cond_5

    const/4 v8, 0x0

    goto :goto_5

    :cond_5
    iget-object v8, v7, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->unearnedBadgeFilter:Landroid/graphics/ColorMatrixColorFilter;

    check-cast v8, Landroid/graphics/ColorFilter;

    :goto_5
    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 351
    nop

    .line 352
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    .line 353
    nop

    .line 354
    new-instance v8, Landroid/graphics/RectF;

    const/high16 v27, 0x40000000    # 2.0f

    div-float v28, v1, v27

    sub-float v3, v32, v28

    div-float v28, v1, v27

    move-object/from16 v38, v4

    .end local v4    # "$this$forEachIndexed$iv":[Z
    .local v38, "$this$forEachIndexed$iv":[Z
    sub-float v4, v31, v28

    div-float v28, v1, v27

    move/from16 v39, v5

    .end local v5    # "columns":I
    .local v39, "columns":I
    add-float v5, v32, v28

    div-float v28, v1, v27

    move/from16 v40, v1

    .end local v1    # "size":F
    .local v40, "size":F
    add-float v1, v31, v28

    invoke-direct {v8, v3, v4, v5, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 355
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artworkPaint:Landroid/graphics/Paint;

    .line 351
    move-object/from16 v5, p1

    invoke-virtual {v5, v2, v0, v8, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 357
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artworkPaint:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 358
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artworkPaint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 359
    move/from16 v37, v6

    move/from16 v28, v29

    move/from16 v29, v35

    move-object/from16 v33, v38

    move/from16 v36, v39

    move-object/from16 v35, v4

    goto :goto_6

    .line 338
    .end local v0    # "source":Landroid/graphics/Rect;
    .end local v36    # "row":I
    .end local v38    # "$this$forEachIndexed$iv":[Z
    .end local v39    # "columns":I
    .end local v40    # "size":F
    .local v1, "row":I
    .restart local v4    # "$this$forEachIndexed$iv":[Z
    .restart local v5    # "columns":I
    :cond_6
    move/from16 v36, v1

    move/from16 v35, v3

    move-object/from16 v38, v4

    move/from16 v39, v5

    const/4 v4, 0x0

    const/high16 v27, 0x40000000    # 2.0f

    move-object/from16 v5, p1

    .line 361
    .end local v1    # "row":I
    .end local v4    # "$this$forEachIndexed$iv":[Z
    .end local v5    # "columns":I
    .restart local v36    # "row":I
    .restart local v38    # "$this$forEachIndexed$iv":[Z
    .restart local v39    # "columns":I
    move/from16 v8, v33

    .end local v33    # "column":I
    .local v8, "column":I
    move-object/from16 v0, p0

    move/from16 v20, v36

    .end local v36    # "row":I
    .local v20, "row":I
    move-object/from16 v1, p1

    move/from16 v28, v29

    move/from16 v2, v25

    move/from16 v29, v35

    move/from16 v3, v24

    move-object/from16 v35, v4

    move-object/from16 v33, v38

    .end local v38    # "$this$forEachIndexed$iv":[Z
    .local v33, "$this$forEachIndexed$iv":[Z
    move/from16 v4, v32

    move/from16 v36, v39

    .end local v39    # "columns":I
    .local v36, "columns":I
    move/from16 v5, v31

    move/from16 v37, v6

    .end local v6    # "rows":I
    .local v37, "rows":I
    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->drawBadgePreview(Landroid/graphics/Canvas;IZFFF)V

    .line 362
    nop

    .line 738
    .end local v8    # "column":I
    .end local v10    # "cellsInRow":I
    .end local v13    # "rowWidth":F
    .end local v20    # "row":I
    .end local v24    # "earned":Z
    .end local v25    # "index":I
    .end local v26    # "$i$a$-forEachIndexed-CompanionHudView$drawBadges$1":I
    .end local v30    # "rowLeft":F
    .end local v31    # "cy":F
    .end local v32    # "cx":F
    :goto_6
    nop

    .end local v22    # "item$iv":Z
    add-int/lit8 v2, v28, 0x1

    move-object/from16 v8, p2

    move/from16 v0, v23

    move/from16 v13, v27

    move/from16 v3, v29

    move-object/from16 v4, v33

    move/from16 v5, v36

    move/from16 v6, v37

    goto/16 :goto_3

    .line 739
    .end local v23    # "index$iv":I
    .end local v33    # "$this$forEachIndexed$iv":[Z
    .end local v36    # "columns":I
    .end local v37    # "rows":I
    .local v0, "index$iv":I
    .restart local v4    # "$this$forEachIndexed$iv":[Z
    .restart local v5    # "columns":I
    .restart local v6    # "rows":I
    :cond_7
    nop

    .line 363
    .end local v0    # "index$iv":I
    .end local v4    # "$this$forEachIndexed$iv":[Z
    .end local v21    # "$i$f$forEachIndexed":I
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 364
    return-void
.end method

.method private final drawBottomPanels(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;)V
    .locals 5
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "telemetry"    # Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->isCastlevania()Z
    move-result v0
    if-eqz v0, :standard_bottom_panels
    return-void
    :standard_bottom_panels
    .line 300
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getHub()Landroid/graphics/RectF;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v0

    .line 301
    .local v0, "hub":Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hubHit:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->isPressed()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 302
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    const/16 v2, 0xa

    const/4 v3, 0x6

    const/16 v4, 0x82

    invoke-static {v4, v4, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 303
    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v2

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 305
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 306
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 307
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getWide()Z

    move-result v2

    if-eqz v2, :cond_1

    const/high16 v2, 0x41c00000    # 24.0f

    goto :goto_0

    :cond_1
    const/high16 v2, 0x41b00000    # 22.0f

    :goto_0
    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 308
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 309
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v3

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    const-string v4, "HUB"

    invoke-virtual {p1, v4, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 310
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getCategoryId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pokemon"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 311
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->badgeLayoutBounds()Landroid/graphics/RectF;

    move-result-object v1

    .line 312
    .local v1, "badgeBounds":Landroid/graphics/RectF;
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;->getBadges()[Z

    move-result-object v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getBadgeCount()I

    move-result v4

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object v3

    const-string v4, "copyOf(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->drawBadges(Landroid/graphics/Canvas;Landroid/graphics/RectF;[Z)V

    .line 313
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getParty()Landroid/graphics/RectF;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;->getParty()Ljava/util/List;

    move-result-object v3

    invoke-direct {p0, p1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->drawParty(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/util/List;)V

    .line 315
    .end local v1    # "badgeBounds":Landroid/graphics/RectF;
    :cond_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 316
    return-void
.end method

.method private final drawNavigation(Landroid/graphics/Canvas;)V
    .locals 0
    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->drawNavigation(Landroid/graphics/Canvas;Landroid/view/View;)V
    return-void
.end method

.method private final drawParty(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/util/List;)V
    .locals 16
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "rect"    # Landroid/graphics/RectF;
    .param p3, "party"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Landroid/graphics/RectF;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;",
            ">;)V"
        }
    .end annotation

    .line 453
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v4

    .line 454
    .local v4, "gap":F
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v5

    const/high16 v6, 0x40e00000    # 7.0f

    mul-float v7, v4, v6

    sub-float/2addr v5, v7

    const/high16 v7, 0x40c00000    # 6.0f

    div-float/2addr v5, v7

    .line 455
    .local v5, "slotWidth":F
    const/4 v7, 0x0

    :goto_0
    const/4 v8, 0x6

    if-ge v7, v8, :cond_3

    move v8, v7

    .local v8, "index":I
    const/4 v9, 0x0

    .line 456
    .local v9, "$i$a$-repeat-CompanionHudView$drawParty$1":I
    iget v10, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v10, v4

    int-to-float v11, v8

    add-float v12, v5, v4

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    .line 457
    .local v10, "left":F
    new-instance v11, Landroid/graphics/RectF;

    iget v12, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v12, v4

    add-float v13, v10, v5

    iget v14, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v14, v4

    invoke-direct {v11, v10, v12, v13, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 458
    .local v11, "slot":Landroid/graphics/RectF;
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v13, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 459
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    const/4 v13, 0x7

    const/16 v14, 0x9

    const/16 v15, 0x78

    const/4 v6, 0x4

    invoke-static {v15, v6, v13, v14}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    invoke-virtual {v12, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 460
    const/high16 v6, 0x40a00000    # 5.0f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v12

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v13

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v12, v13, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 461
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v13, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 462
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v14

    invoke-static {v14, v13}, Ljava/lang/Math;->max(FF)F

    move-result v13

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 463
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    const/16 v13, 0x4f

    const/16 v14, 0x54

    const/16 v15, 0x4c

    invoke-static {v15, v13, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v13

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 464
    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v12

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v13

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v12, v13, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 465
    move-object/from16 v12, p3

    invoke-static {v12, v8}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;

    if-nez v13, :cond_0

    goto/16 :goto_1

    .line 466
    .local v13, "member":Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;
    :cond_0
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;->getSprite()Landroid/graphics/Bitmap;

    move-result-object v14

    if-eqz v14, :cond_1

    .line 727
    .local v14, "it":Landroid/graphics/Bitmap;
    const/4 v15, 0x0

    .line 466
    .local v15, "$i$a$-let-CompanionHudView$drawParty$1$1":I
    invoke-direct {v0, v1, v14, v11}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->drawPartySprite(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    .line 467
    .end local v14    # "it":Landroid/graphics/Bitmap;
    .end local v15    # "$i$a$-let-CompanionHudView$drawParty$1$1":I
    :cond_1
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;->isShiny()Z

    move-result v14

    if-eqz v14, :cond_2

    .line 468
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v15, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 469
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    const/16 v15, 0xd2

    const/16 v6, 0x23

    const/16 v3, 0xff

    invoke-static {v3, v15, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v14, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 470
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 471
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 472
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    const/high16 v6, 0x41900000    # 18.0f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v6

    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result v14

    const/high16 v15, 0x40400000    # 3.0f

    div-float/2addr v14, v15

    invoke-static {v6, v14}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 473
    iget v3, v11, Landroid/graphics/RectF;->right:F

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v14

    sub-float/2addr v3, v14

    iget v14, v11, Landroid/graphics/RectF;->top:F

    const/high16 v15, 0x41880000    # 17.0f

    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v15

    add-float/2addr v14, v15

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    const-string v6, "\u2605"

    invoke-virtual {v1, v6, v3, v14, v15}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 475
    :cond_2
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 476
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    const/4 v6, -0x1

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 477
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 478
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 479
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    const/high16 v6, 0x41300000    # 11.0f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v6

    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result v14

    const/high16 v15, 0x40e00000    # 7.0f

    div-float/2addr v14, v15

    invoke-static {v6, v14}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 480
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;->getName()Ljava/lang/String;

    move-result-object v3

    const/16 v6, 0xa

    invoke-static {v3, v6}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    iget v14, v11, Landroid/graphics/RectF;->bottom:F

    const/high16 v15, 0x40a00000    # 5.0f

    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v15

    sub-float/2addr v14, v15

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v6, v14, v15}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 481
    nop

    .line 455
    .end local v8    # "index":I
    .end local v9    # "$i$a$-repeat-CompanionHudView$drawParty$1":I
    .end local v10    # "left":F
    .end local v11    # "slot":Landroid/graphics/RectF;
    .end local v13    # "member":Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;
    :goto_1
    add-int/lit8 v7, v7, 0x1

    const/high16 v3, 0x40800000    # 4.0f

    const/high16 v6, 0x40e00000    # 7.0f

    goto/16 :goto_0

    .line 482
    :cond_3
    move-object/from16 v12, p3

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 483
    return-void
.end method

.method private final drawPartySprite(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .locals 18
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;
    .param p3, "slot"    # Landroid/graphics/RectF;

    .line 488
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    if-ne v2, v3, :cond_0

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    goto :goto_0

    :cond_0
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    .line 489
    .local v2, "frameHeight":I
    :goto_0
    new-instance v3, Landroid/graphics/Rect;

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    const/4 v5, 0x0

    invoke-direct {v3, v5, v5, v4, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 490
    .local v3, "source":Landroid/graphics/Rect;
    const/high16 v4, 0x41900000    # 18.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v4

    .line 491
    .local v4, "labelSpace":F
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v6

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v7

    sub-float/2addr v6, v7

    .line 492
    .local v6, "availableWidth":F
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->height()F

    move-result v7

    sub-float/2addr v7, v4

    const/high16 v8, 0x40a00000    # 5.0f

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v8

    sub-float/2addr v7, v8

    .line 493
    .local v7, "availableHeight":F
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    div-float v8, v6, v8

    int-to-float v9, v2

    div-float v9, v7, v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 494
    .local v8, "scale":F
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v8

    .line 495
    .local v9, "width":F
    int-to-float v10, v2

    mul-float/2addr v10, v8

    .line 496
    .local v10, "height":F
    new-instance v11, Landroid/graphics/RectF;

    .line 497
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerX()F

    move-result v12

    const/high16 v13, 0x40000000    # 2.0f

    div-float v14, v9, v13

    sub-float/2addr v12, v14

    iget v14, v1, Landroid/graphics/RectF;->top:F

    sub-float v15, v7, v10

    div-float/2addr v15, v13

    add-float/2addr v14, v15

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v15

    add-float/2addr v14, v15

    .line 498
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerX()F

    move-result v15

    div-float v16, v9, v13

    add-float v15, v15, v16

    iget v5, v1, Landroid/graphics/RectF;->top:F

    add-float v17, v7, v10

    div-float v17, v17, v13

    add-float v5, v5, v17

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v13

    add-float/2addr v5, v13

    .line 496
    invoke-direct {v11, v12, v14, v15, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v5, v11

    .line 500
    .local v5, "destination":Landroid/graphics/RectF;
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artworkPaint:Landroid/graphics/Paint;

    const/4 v12, 0x0

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 501
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artworkPaint:Landroid/graphics/Paint;

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    invoke-virtual {v12, v13, v3, v5, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 502
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artworkPaint:Landroid/graphics/Paint;

    const/4 v14, 0x1

    invoke-virtual {v11, v14}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 503
    return-void
.end method

.method private final drawStatus(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;)V
    .locals 9
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "telemetry"    # Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->isCastlevania()Z
    move-result v0
    if-eqz v0, :standard_status_row
    invoke-static {p1, p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->drawStatus(Landroid/graphics/Canvas;Landroid/view/View;Ljava/lang/Object;)V
    return-void

    :standard_status_row
    move-object v0, p1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getStatus()Landroid/graphics/RectF;
    move-result-object v1
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;
    move-result-object v1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getDisplayName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;->getStatus()Ljava/lang/String;
    move-result-object v4
    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nativeMenuStatus(Landroid/view/View;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;->getLocation()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;->getItemSummary()Ljava/lang/String;
    move-result-object v6
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getWide()Z
    move-result v7
    iget v8, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artScale:F
    invoke-static/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/CompanionStatusRow;->draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZF)V
    return-void
.end method

.method private final drawTabIcon(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;FFF)V
    .locals 16
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "tab"    # Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;
    .param p3, "cx"    # F
    .param p4, "cy"    # F
    .param p5, "radius"    # F

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->isCastlevania()Z
    move-result v0
    if-eqz v0, :standard_tab_icon
    move-object/from16 v0, p2
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->QUESTS:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;
    if-ne v0, v1, :standard_tab_icon
    move-object/from16 v0, p1
    move/from16 v1, p3
    move/from16 v2, p4
    move/from16 v3, p5
    invoke-static {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->drawHubIcon(Landroid/graphics/Canvas;FFF)V
    return-void
    :standard_tab_icon
    .line 218
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move/from16 v8, p3

    move/from16 v9, p4

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 219
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artPx(F)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 220
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    const/16 v2, 0xcd

    const/16 v3, 0xae

    const/16 v4, 0xda

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 221
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const v10, 0x3e4ccccd    # 0.2f

    const v11, 0x3ec28f5c    # 0.38f

    const v12, 0x3eae147b    # 0.34f

    packed-switch v1, :pswitch_data_0

    new-instance v1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v1

    .line 256
    :pswitch_0
    const v1, 0x3f3851ec    # 0.72f

    mul-float v2, p5, v1

    sub-float v2, v8, v2

    .line 257
    .local v2, "left":F
    mul-float v1, v1, p5

    add-float/2addr v1, v8

    .line 258
    .local v1, "right":F
    sub-float v3, v9, p5

    .line 259
    .local v3, "top":F
    add-float v4, v9, p5

    .line 260
    .local v4, "bottom":F
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v2, v3, v1, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v6, 0x3df5c28f    # 0.12f

    mul-float v13, p5, v6

    mul-float v14, p5, v6

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v5, v13, v14, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 261
    mul-float v5, p5, v11

    add-float/2addr v5, v2

    mul-float v12, v12, p5

    add-float/2addr v12, v3

    const v13, 0x3e3851ec    # 0.18f

    mul-float v13, v13, p5

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v5, v12, v13, v14}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 262
    const/high16 v5, 0x3e800000    # 0.25f

    mul-float v12, p5, v5

    add-float/2addr v12, v3

    const v13, 0x3d6147ae    # 0.055f

    mul-float v14, p5, v13

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v12, v14, v15}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 263
    mul-float v10, v10, p5

    add-float/2addr v10, v8

    mul-float v5, v5, p5

    add-float/2addr v5, v3

    mul-float v12, p5, v13

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v10, v5, v12, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 264
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V

    .line 265
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    const v10, 0x3e0f5c29    # 0.14f

    mul-float v12, p5, v10

    add-float/2addr v12, v2

    const v13, 0x3f0f5c29    # 0.56f

    mul-float v14, p5, v13

    add-float/2addr v14, v3

    invoke-virtual {v5, v12, v14}, Landroid/graphics/Path;->moveTo(FF)V

    .line 266
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    const v12, 0x3d4ccccd    # 0.05f

    mul-float v12, v12, p5

    sub-float v12, v8, v12

    mul-float v13, v13, p5

    add-float/2addr v13, v3

    invoke-virtual {v5, v12, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 267
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    const v12, 0x3e6147ae    # 0.22f

    mul-float v12, v12, p5

    add-float/2addr v12, v8

    mul-float v13, p5, v11

    add-float/2addr v13, v3

    invoke-virtual {v5, v12, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 268
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    const v12, 0x3dcccccd    # 0.1f

    mul-float v13, p5, v12

    sub-float v13, v1, v13

    mul-float v11, v11, p5

    add-float/2addr v11, v3

    invoke-virtual {v5, v13, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 269
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    mul-float v11, p5, v12

    sub-float v11, v1, v11

    mul-float v12, p5, v6

    sub-float v12, v4, v12

    invoke-virtual {v5, v11, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 270
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    mul-float v10, v10, p5

    add-float/2addr v10, v2

    mul-float v6, v6, p5

    sub-float v6, v4, v6

    invoke-virtual {v5, v10, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 271
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->close()V

    .line 272
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v5, v6}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .end local v1    # "right":F
    .end local v2    # "left":F
    .end local v3    # "top":F
    .end local v4    # "bottom":F
    goto/16 :goto_1

    .line 244
    :pswitch_1
    const v1, 0x3ed70a3d    # 0.42f

    mul-float v1, v1, p5

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v9, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 245
    const/4 v1, 0x0

    move v10, v1

    :goto_0
    const/16 v1, 0x8

    if-ge v10, v1, :cond_0

    move v11, v10

    .local v11, "index":I
    const/4 v12, 0x0

    .line 246
    .local v12, "$i$a$-repeat-CompanionHudView$drawTabIcon$1":I
    int-to-double v1, v11

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide/high16 v3, 0x4010000000000000L    # 4.0

    div-double v13, v1, v3

    .line 247
    .local v13, "angle":D
    nop

    .line 248
    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float v1, v1, p5

    const v2, 0x3f147ae1    # 0.58f

    mul-float/2addr v1, v2

    add-float v3, v8, v1

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v1, v4

    mul-float v1, v1, p5

    mul-float/2addr v1, v2

    add-float v4, v9, v1

    .line 249
    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float v1, v1, p5

    add-float v5, v8, v1

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float v1, v1, p5

    add-float v6, v9, v1

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    .line 247
    move-object/from16 v1, p1

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move-object v6, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 251
    nop

    .line 245
    .end local v11    # "index":I
    .end local v12    # "$i$a$-repeat-CompanionHudView$drawTabIcon$1":I
    .end local v13    # "angle":D
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 229
    :pswitch_2
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 230
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    sub-float v2, v8, p5

    const/high16 v10, 0x3f400000    # 0.75f

    mul-float v3, p5, v10

    sub-float v3, v9, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 231
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    mul-float v2, p5, v12

    sub-float v2, v8, v2

    sub-float v3, v9, p5

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 232
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    mul-float v2, p5, v12

    add-float/2addr v2, v8

    mul-float v3, p5, v10

    sub-float v3, v9, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 233
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    add-float v2, v8, p5

    sub-float v3, v9, p5

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 234
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    add-float v2, v8, p5

    mul-float v3, p5, v10

    add-float/2addr v3, v9

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 235
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    mul-float v2, p5, v12

    add-float/2addr v2, v8

    add-float v3, v9, p5

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 236
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    mul-float v2, p5, v12

    sub-float v2, v8, v2

    mul-float v3, p5, v10

    add-float/2addr v3, v9

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 237
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    sub-float v2, v8, p5

    add-float v3, v9, p5

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 238
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 239
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->iconPath:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 240
    mul-float v1, p5, v12

    sub-float v2, v8, v1

    sub-float v3, v9, p5

    mul-float v1, p5, v12

    sub-float v4, v8, v1

    mul-float v1, p5, v10

    add-float v5, v9, v1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 241
    mul-float v1, p5, v12

    add-float v2, v8, v1

    mul-float v1, p5, v10

    sub-float v3, v9, v1

    mul-float v1, p5, v12

    add-float v4, v8, v1

    add-float v5, v9, p5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1

    .line 223
    :pswitch_3
    new-instance v1, Landroid/graphics/RectF;

    const v2, 0x3f266666    # 0.65f

    mul-float v3, p5, v2

    sub-float v3, v8, v3

    sub-float v4, v9, p5

    mul-float v2, v2, p5

    add-float/2addr v2, v8

    add-float v5, v9, p5

    invoke-direct {v1, v3, v4, v2, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v2, 0x3e19999a    # 0.15f

    mul-float v3, p5, v2

    mul-float v2, v2, p5

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 224
    mul-float v1, p5, v11

    sub-float v2, v8, v1

    const v12, 0x3eb33333    # 0.35f

    mul-float v1, p5, v12

    sub-float v3, v9, v1

    mul-float v1, p5, v11

    add-float v4, v8, v1

    mul-float v1, p5, v12

    sub-float v5, v9, v1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 225
    mul-float v1, p5, v11

    sub-float v2, v8, v1

    mul-float v1, p5, v11

    add-float v4, v8, v1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v3, p4

    move/from16 v5, p4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 226
    mul-float v1, p5, v11

    sub-float v2, v8, v1

    mul-float v1, p5, v12

    add-float v3, v9, v1

    mul-float v1, p5, v10

    add-float v4, v8, v1

    mul-float v1, p5, v12

    add-float v5, v9, v1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 275
    :cond_0
    :goto_1
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->uiPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 276
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final gameMapViewDropdown()Landroid/view/View;
    .locals 20

    .line 622
    move-object/from16 v7, p0

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v9, v8

    .local v9, "$this$gameMapViewDropdown_u24lambda_u2448":Landroid/widget/LinearLayout;
    const/4 v10, 0x0

    .line 623
    .local v10, "$i$a$-apply-CompanionHudView$gameMapViewDropdown$1":I
    const/16 v0, 0x10

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 624
    const/16 v0, 0x8

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v1

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v2

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v3

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v0

    invoke-virtual {v9, v1, v2, v3, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 625
    const/16 v5, 0x8

    const/4 v6, 0x0

    const-string v1, "Map view"

    const/high16 v2, 0x41880000    # 17.0f

    const/4 v3, -0x1

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->text$default(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Ljava/lang/String;FIZILjava/lang/Object;)Landroid/widget/TextView;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v4, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 627
    const/4 v0, 0x3

    new-array v0, v0, [Lkotlin/Pair;

    const-string v1, "Use Main Setting"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v0, v4

    .line 628
    const-string v1, "Full Map"

    const-string v2, "full"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 627
    nop

    .line 629
    const-string v1, "Fit Map"

    const-string v2, "fit"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 627
    nop

    .line 626
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 631
    .local v0, "choices":Ljava/util/List;
    new-instance v1, Landroid/widget/Spinner;

    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    move-object v2, v1

    .local v2, "$this$gameMapViewDropdown_u24lambda_u2448_u24lambda_u2447":Landroid/widget/Spinner;
    const/4 v3, 0x0

    .line 632
    .local v3, "$i$a$-apply-CompanionHudView$gameMapViewDropdown$1$1":I
    invoke-virtual {v2}, Landroid/widget/Spinner;->getContext()Landroid/content/Context;

    move-result-object v5

    move-object v6, v0

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 740
    .local v11, "$i$f$map":I
    new-instance v12, Ljava/util/ArrayList;

    const/16 v13, 0xa

    invoke-static {v6, v13}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v12, Ljava/util/Collection;

    .local v12, "destination$iv$iv":Ljava/util/Collection;
    move-object v13, v6

    .local v13, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 741
    .local v14, "$i$f$mapTo":I
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_0
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_0

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .line 742
    .local v16, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v17, v16

    check-cast v17, Lkotlin/Pair;

    .local v17, "it":Lkotlin/Pair;
    const/16 v18, 0x0

    .line 632
    .local v18, "$i$a$-map-CompanionHudView$gameMapViewDropdown$1$1$1":I
    invoke-virtual/range {v17 .. v17}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v4, v19

    check-cast v4, Ljava/lang/String;

    .line 742
    .end local v17    # "it":Lkotlin/Pair;
    .end local v18    # "$i$a$-map-CompanionHudView$gameMapViewDropdown$1$1$1":I
    invoke-interface {v12, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    goto :goto_0

    .line 743
    .end local v16    # "item$iv$iv":Ljava/lang/Object;
    :cond_0
    nop

    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .end local v13    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$mapTo":I
    move-object v4, v12

    check-cast v4, Ljava/util/List;

    .line 740
    nop

    .line 632
    .end local v6    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$map":I
    new-instance v6, Landroid/widget/ArrayAdapter;

    const v11, 0x1090009

    invoke-direct {v6, v5, v11, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    check-cast v6, Landroid/widget/SpinnerAdapter;

    invoke-virtual {v2, v6}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 633
    sget-object v4, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "getContext(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, v7, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v6

    const-string v11, "map_view_mode"

    invoke-virtual {v4, v5, v6, v11}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->gameText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 634
    .local v4, "override":Ljava/lang/String;
    move-object v5, v0

    .local v5, "$this$indexOfFirst$iv":Ljava/util/List;
    const/4 v6, 0x0

    .line 744
    .local v6, "$i$f$indexOfFirst":I
    const/4 v11, 0x0

    .line 745
    .local v11, "index$iv":I
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_2

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 746
    .local v13, "item$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lkotlin/Pair;

    .local v14, "it":Lkotlin/Pair;
    const/4 v15, 0x0

    .line 634
    .local v15, "$i$a$-indexOfFirst-CompanionHudView$gameMapViewDropdown$1$1$2":I
    move/from16 v16, v3

    .end local v3    # "$i$a$-apply-CompanionHudView$gameMapViewDropdown$1$1":I
    .local v16, "$i$a$-apply-CompanionHudView$gameMapViewDropdown$1$1":I
    invoke-virtual {v14}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    .line 746
    .end local v14    # "it":Lkotlin/Pair;
    .end local v15    # "$i$a$-indexOfFirst-CompanionHudView$gameMapViewDropdown$1$1$2":I
    if-eqz v3, :cond_1

    .line 747
    goto :goto_2

    .line 748
    :cond_1
    nop

    .end local v13    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v11, v11, 0x1

    move/from16 v3, v16

    goto :goto_1

    .line 750
    .end local v16    # "$i$a$-apply-CompanionHudView$gameMapViewDropdown$1$1":I
    .restart local v3    # "$i$a$-apply-CompanionHudView$gameMapViewDropdown$1$1":I
    :cond_2
    move/from16 v16, v3

    .end local v3    # "$i$a$-apply-CompanionHudView$gameMapViewDropdown$1$1":I
    .restart local v16    # "$i$a$-apply-CompanionHudView$gameMapViewDropdown$1$1":I
    const/4 v3, -0x1

    move v11, v3

    .line 634
    .end local v5    # "$this$indexOfFirst$iv":Ljava/util/List;
    .end local v6    # "$i$f$indexOfFirst":I
    .end local v11    # "index$iv":I
    :goto_2
    const/4 v3, 0x0

    invoke-static {v11, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    invoke-virtual {v2, v5, v3}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 635
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$gameMapViewDropdown$1$1$3;

    invoke-direct {v3, v2, v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$gameMapViewDropdown$1$1$3;-><init>(Landroid/widget/Spinner;Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Ljava/util/List;)V

    check-cast v3, Landroid/widget/AdapterView$OnItemSelectedListener;

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 642
    nop

    .line 631
    .end local v2    # "$this$gameMapViewDropdown_u24lambda_u2448_u24lambda_u2447":Landroid/widget/Spinner;
    .end local v4    # "override":Ljava/lang/String;
    .end local v16    # "$i$a$-apply-CompanionHudView$gameMapViewDropdown$1$1":I
    check-cast v1, Landroid/view/View;

    .line 642
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0xfa

    invoke-direct {v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v3

    const/16 v4, 0x36

    invoke-direct {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    .line 631
    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 643
    nop

    .line 622
    .end local v0    # "choices":Ljava/util/List;
    .end local v9    # "$this$gameMapViewDropdown_u24lambda_u2448":Landroid/widget/LinearLayout;
    .end local v10    # "$i$a$-apply-CompanionHudView$gameMapViewDropdown$1":I
    check-cast v8, Landroid/view/View;

    .line 643
    return-object v8
.end method

.method private final gameSettingSwitch(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/Switch;
    .locals 7
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "default"    # Z

    .line 656
    new-instance v0, Landroid/widget/Switch;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    move-object v1, v0

    .local v1, "$this$gameSettingSwitch_u24lambda_u2452":Landroid/widget/Switch;
    const/4 v2, 0x0

    .line 657
    .local v2, "$i$a$-apply-CompanionHudView$gameSettingSwitch$1":I
    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 658
    const/high16 v3, 0x41880000    # 17.0f

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setTextSize(F)V

    .line 659
    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setTextColor(I)V

    .line 660
    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v5

    invoke-virtual {v1, v4, v6, v3, v5}, Landroid/widget/Switch;->setPadding(IIII)V

    .line 661
    sget-object v3, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual {v1}, Landroid/widget/Switch;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "getContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5, p2, p3}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->gameBoolean(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setChecked(Z)V

    .line 662
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda9;

    invoke-direct {v3, v1, p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda9;-><init>(Landroid/widget/Switch;Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 666
    nop

    .line 656
    .end local v1    # "$this$gameSettingSwitch_u24lambda_u2452":Landroid/widget/Switch;
    .end local v2    # "$i$a$-apply-CompanionHudView$gameSettingSwitch$1":I
    nop

    .line 666
    return-object v0
.end method

.method private static final gameSettingSwitch$lambda$52$lambda$51(Landroid/widget/Switch;Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Ljava/lang/String;Landroid/widget/CompoundButton;Z)V
    .locals 2
    .param p0, "$this_apply"    # Landroid/widget/Switch;
    .param p1, "this$0"    # Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;
    .param p2, "$key"    # Ljava/lang/String;
    .param p4, "checked"    # Z

    .line 663
    sget-object p3, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual {p0}, Landroid/widget/Switch;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "getContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v0, v1, p2, p4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->setGameBoolean(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 664
    iget-object p3, p1, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->telemetrySource:Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;

    if-eqz p3, :cond_0

    invoke-interface {p3}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;->onCompanionSettingsChanged()V

    .line 665
    :cond_0
    return-void
.end method

.method private final getBadgeArtwork()Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->badgeArtwork$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;

    return-object v0
.end method

.method private static final hubHit$lambda$18$lambda$16(Lkotlin/jvm/functions/Function0;Landroid/view/View;)V
    .locals 0
    .param p0, "$onHub"    # Lkotlin/jvm/functions/Function0;
    .param p1, "it"    # Landroid/view/View;

    .line 102
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private static final hubHit$lambda$18$lambda$17(Landroid/view/View;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4
    .param p0, "$this_apply"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .line 104
    const/4 p1, 0x3

    new-array v0, p1, [Ljava/lang/Integer;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    const/4 v2, 0x2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v2

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 105
    :cond_0
    return v1
.end method

.method private final layoutAt(Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 4
    .param p1, "view"    # Landroid/view/View;
    .param p2, "rect"    # Landroid/graphics/Rect;

    .line 697
    iget v0, p2, Landroid/graphics/Rect;->left:I

    iget v1, p2, Landroid/graphics/Rect;->top:I

    iget v2, p2, Landroid/graphics/Rect;->right:I

    iget v3, p2, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/View;->layout(IIII)V

    return-void
.end method

.method private static final mapHit$lambda$11$lambda$10(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Landroid/view/View;)V
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;
    .param p1, "it"    # Landroid/view/View;

    .line 94
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->mapPage:Landroid/widget/FrameLayout;
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->returnToLive(Landroid/view/View;)V
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->MAP:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->showTab(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;)V

    return-void
.end method

.method private final measureExactly(Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 3
    .param p1, "view"    # Landroid/view/View;
    .param p2, "rect"    # Landroid/graphics/Rect;

    .line 693
    nop

    .line 694
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 695
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 693
    invoke-virtual {p1, v0, v1}, Landroid/view/View;->measure(II)V

    .line 696
    return-void
.end method

.method private final navigationBounds()Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->isCastlevania()Z
    move-result v0
    if-eqz v0, :standard_navigation_bounds
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->navigationBounds(Landroid/view/View;)Ljava/util/List;
    move-result-object v0
    return-object v0
    :standard_navigation_bounds

    .line 549
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hasNationalDex:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getNav()Ljava/util/List;

    move-result-object v0

    goto/16 :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getWide()Z

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x4

    if-eqz v0, :cond_1

    .line 551
    new-array v0, v5, [Landroid/graphics/RectF;

    new-instance v5, Landroid/graphics/RectF;

    const/high16 v6, 0x41700000    # 15.0f

    const/high16 v7, 0x434d0000    # 205.0f

    const/high16 v8, 0x41300000    # 11.0f

    const/high16 v9, 0x433e0000    # 190.0f

    invoke-direct {v5, v8, v6, v9, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    aput-object v5, v0, v4

    new-instance v4, Landroid/graphics/RectF;

    const/high16 v5, 0x43570000    # 215.0f

    const v6, 0x43ca8000    # 405.0f

    invoke-direct {v4, v8, v5, v9, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    aput-object v4, v0, v3

    .line 552
    new-instance v3, Landroid/graphics/RectF;

    const v4, 0x43cf8000    # 415.0f

    const v5, 0x44174000    # 605.0f

    invoke-direct {v3, v8, v4, v9, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    aput-object v3, v0, v2

    .line 551
    nop

    .line 552
    new-instance v2, Landroid/graphics/RectF;

    const v3, 0x4419c000    # 615.0f

    const/high16 v4, 0x444a0000    # 808.0f

    invoke-direct {v2, v8, v3, v9, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    aput-object v2, v0, v1

    .line 551
    nop

    .line 550
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 556
    :cond_1
    new-array v0, v5, [Landroid/graphics/RectF;

    new-instance v5, Landroid/graphics/RectF;

    const/high16 v6, 0x41100000    # 9.0f

    const v7, 0x43a48000    # 329.0f

    const/high16 v8, 0x41200000    # 10.0f

    const/high16 v9, 0x42940000    # 74.0f

    invoke-direct {v5, v6, v8, v7, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    aput-object v5, v0, v4

    new-instance v4, Landroid/graphics/RectF;

    const v5, 0x43a98000    # 339.0f

    const v6, 0x4424c000    # 659.0f

    invoke-direct {v4, v5, v8, v6, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    aput-object v4, v0, v3

    .line 557
    new-instance v3, Landroid/graphics/RectF;

    const v4, 0x44274000    # 669.0f

    const v5, 0x4479c000    # 999.0f

    invoke-direct {v3, v4, v8, v5, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    aput-object v3, v0, v2

    .line 556
    nop

    .line 557
    new-instance v2, Landroid/graphics/RectF;

    const v3, 0x447c4000    # 1009.0f

    const v4, 0x44a6a000    # 1333.0f

    invoke-direct {v2, v3, v8, v4, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    aput-object v2, v0, v1

    .line 556
    nop

    .line 555
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 559
    :goto_0
    return-object v0
.end method

.method private final navigationTabs()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 542
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v0

    move-object v1, v0

    .local v1, "$this$navigationTabs_u24lambda_u2430":Ljava/util/List;
    const/4 v2, 0x0

    .line 543
    .local v2, "$i$a$-buildList-CompanionHudView$navigationTabs$1":I
    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->QUESTS:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->isCastlevania()Z
    move-result v4
    if-eqz v4, :standard_quests_label
    const-string v4, "Hub"
    goto :navigation_label_ready
    :standard_quests_label
    const-string v4, "Quests"
    :navigation_label_ready

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 544
    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->MAP:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    const-string v4, "Map"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 545
    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->SETTINGS:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    const-string v4, "Settings"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 546
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hasNationalDex:Z

    if-eqz v3, :cond_0

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->DEX:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    const-string v4, "Dex"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 547
    :cond_0
    nop

    .line 542
    .end local v1    # "$this$navigationTabs_u24lambda_u2430":Ljava/util/List;
    .end local v2    # "$i$a$-buildList-CompanionHudView$navigationTabs$1":I
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 547
    return-object v0
.end method

.method private final questEmptyState()Lkotlin/Pair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 587
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getQuestTracking()Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/QuestTrackingSupport;->ordinal()I

    move-result v0

    aget v0, v1, v0

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 591
    :pswitch_0
    const-string v0, "NO ACTIVE QUESTS"

    const-string v1, "Tracked quests will appear here."

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    goto :goto_0

    .line 590
    :pswitch_1
    const-string v0, "QUEST TRACKING IN PROGRESS"

    const-string v1, "Quest data was found, but this version is not ready yet."

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    goto :goto_0

    .line 589
    :pswitch_2
    const-string v0, "QUEST LOG UNAVAILABLE"

    const-string v1, "Quest data has not been mapped for this game."

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    goto :goto_0

    .line 588
    :pswitch_3
    const-string v0, "NO QUEST LOG"

    const-string v1, "This game does not use quests."

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 592
    :goto_0
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static final questsHit$lambda$9$lambda$8(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Landroid/view/View;)V
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;
    .param p1, "it"    # Landroid/view/View;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->isCastlevania()Z
    move-result v0
    if-eqz v0, :standard_quests_action
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hubHit:Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->performClick()Z
    return-void
    :standard_quests_action
    .line 93
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->QUESTS:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->showTab(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;)V

    return-void
.end method

.method private final regularPolygon(Landroid/graphics/Path;FFFID)V
    .locals 8
    .param p1, "path"    # Landroid/graphics/Path;
    .param p2, "cx"    # F
    .param p3, "cy"    # F
    .param p4, "radius"    # F
    .param p5, "points"    # I
    .param p6, "rotation"    # D

    .line 443
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p5, :cond_1

    move v1, v0

    .local v1, "point":I
    const/4 v2, 0x0

    .line 444
    .local v2, "$i$a$-repeat-CompanionHudView$regularPolygon$1":I
    int-to-double v3, v1

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v3, v5

    const/4 v5, 0x2

    int-to-double v5, v5

    mul-double/2addr v3, v5

    int-to-double v5, p5

    div-double/2addr v3, v5

    add-double/2addr v3, p6

    .line 445
    .local v3, "angle":D
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v5, p4

    add-float/2addr v5, p2

    .line 446
    .local v5, "x":F
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, p4

    add-float/2addr v6, p3

    .line 447
    .local v6, "y":F
    if-nez v1, :cond_0

    invoke-virtual {p1, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    :cond_0
    invoke-virtual {p1, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 448
    :goto_1
    nop

    .line 443
    .end local v1    # "point":I
    .end local v2    # "$i$a$-repeat-CompanionHudView$regularPolygon$1":I
    .end local v3    # "angle":D
    .end local v5    # "x":F
    .end local v6    # "y":F
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 449
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    .line 450
    return-void
.end method

.method private final setRect(Landroid/graphics/Rect;Landroid/graphics/RectF;)V
    .locals 5
    .param p1, "target"    # Landroid/graphics/Rect;
    .param p2, "reference"    # Landroid/graphics/RectF;

    .line 690
    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v0

    .line 691
    .local v0, "rect":Landroid/graphics/RectF;
    iget v1, v0, Landroid/graphics/RectF;->left:F

    float-to-int v1, v1

    iget v2, v0, Landroid/graphics/RectF;->top:F

    float-to-int v2, v2

    iget v3, v0, Landroid/graphics/RectF;->right:F

    float-to-int v3, v3

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    float-to-int v4, v4

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 692
    return-void
.end method

.method private final settingSwitch(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/Switch;
    .locals 7
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "default"    # Z

    .line 646
    new-instance v0, Landroid/widget/Switch;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    move-object v1, v0

    .local v1, "$this$settingSwitch_u24lambda_u2450":Landroid/widget/Switch;
    const/4 v2, 0x0

    .line 647
    .local v2, "$i$a$-apply-CompanionHudView$settingSwitch$1":I
    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 648
    const/high16 v3, 0x41880000    # 17.0f

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setTextSize(F)V

    .line 649
    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setTextColor(I)V

    .line 650
    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dp(I)I

    move-result v5

    invoke-virtual {v1, v4, v6, v3, v5}, Landroid/widget/Switch;->setPadding(IIII)V

    .line 651
    sget-object v3, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual {v1}, Landroid/widget/Switch;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "getContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v4, p2, p3}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setChecked(Z)V

    .line 652
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda8;

    invoke-direct {v3, v1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$$ExternalSyntheticLambda8;-><init>(Landroid/widget/Switch;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 653
    nop

    .line 646
    .end local v1    # "$this$settingSwitch_u24lambda_u2450":Landroid/widget/Switch;
    .end local v2    # "$i$a$-apply-CompanionHudView$settingSwitch$1":I
    nop

    .line 653
    return-object v0
.end method

.method private static final settingSwitch$lambda$50$lambda$49(Landroid/widget/Switch;Ljava/lang/String;Landroid/widget/CompoundButton;Z)V
    .locals 2
    .param p0, "$this_apply"    # Landroid/widget/Switch;
    .param p1, "$key"    # Ljava/lang/String;
    .param p3, "checked"    # Z

    .line 652
    sget-object p2, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual {p0}, Landroid/widget/Switch;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "getContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v0, p1, p3}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->setBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method private static final settingsHit$lambda$13$lambda$12(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Landroid/view/View;)V
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;
    .param p1, "it"    # Landroid/view/View;

    .line 95
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->SETTINGS:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->showTab(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;)V

    return-void
.end method

.method private final showTab(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;)V
    .locals 5
    .param p1, "tab"    # Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    .line 534
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->DEX:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dexPage:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    if-nez v0, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->MAP:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->activeTab:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    .line 535
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->questPage:Landroid/view/View;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->activeTab:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->QUESTS:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    const/4 v3, 0x0

    const/16 v4, 0x8

    if-ne v1, v2, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    move v1, v4

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 536
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->mapPage:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->activeTab:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->MAP:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    if-ne v1, v2, :cond_2

    move v1, v3

    goto :goto_2

    :cond_2
    move v1, v4

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 537
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingsPage:Landroid/view/View;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->activeTab:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->SETTINGS:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    if-ne v1, v2, :cond_3

    move v1, v3

    goto :goto_3

    :cond_3
    move v1, v4

    :goto_3
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 538
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dexPage:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    if-eqz v0, :cond_5

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->activeTab:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->DEX:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    if-ne v1, v2, :cond_4

    goto :goto_4

    :cond_4
    move v3, v4

    :goto_4
    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->setVisibility(I)V

    .line 539
    :cond_5
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->invalidate()V

    .line 540
    return-void
.end method

.method private final text(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 4
    .param p1, "value"    # Ljava/lang/String;
    .param p2, "size"    # F
    .param p3, "color"    # I
    .param p4, "bold"    # Z

    .line 668
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v1, v0

    .local v1, "$this$text_u24lambda_u2453":Landroid/widget/TextView;
    const/4 v2, 0x0

    .line 669
    .local v2, "$i$a$-apply-CompanionHudView$text$1":I
    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 670
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 671
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 672
    if-eqz p4, :cond_0

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 673
    :cond_0
    nop

    .line 668
    .end local v1    # "$this$text_u24lambda_u2453":Landroid/widget/TextView;
    .end local v2    # "$i$a$-apply-CompanionHudView$text$1":I
    nop

    .line 673
    return-object v0
.end method

.method static synthetic text$default(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Ljava/lang/String;FIZILjava/lang/Object;)Landroid/widget/TextView;
    .locals 0

    .line 668
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final getMapPage()Landroid/widget/FrameLayout;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->mapPage:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public final isMapVisible()Z
    .locals 2

    .line 138
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->activeTab:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;->MAP:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$Tab;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 701
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->telemetrySource:Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;->setHudEmbedded(Z)V

    .line 702
    :cond_0
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 703
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onDraw(Landroid/graphics/Canvas;)V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->isMapOnly(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :seasons_map_shell_draw_done
    return-void
    :seasons_map_shell_draw_done

    .line 164
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->telemetrySource:Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;->hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    const/16 v7, 0x1e

    const/4 v8, 0x0

    const-string v2, "Waiting for game"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 165
    .local v0, "telemetry":Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getWide()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->topFrame:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->bottomFrame:Landroid/graphics/Bitmap;

    .line 166
    .local v1, "frame":Landroid/graphics/Bitmap;
    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getWidth()F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layout:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$HudLayout;->getHeight()F

    move-result v3

    const/4 v4, 0x0

    invoke-direct {p0, v4, v4, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artRect(FFFF)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->artworkPaint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {p1, v1, v4, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->isCastlevania()Z
    move-result v1
    if-eqz v1, :standard_footer_art
    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->coverFooter(Landroid/graphics/Canvas;Landroid/view/View;)V
    :standard_footer_art
    .line 167
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->drawNavigation(Landroid/graphics/Canvas;)V

    .line 168
    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->drawStatus(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;)V

    .line 169
    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->drawBottomPanels(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;)V

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/DragonQuarterHud;->coverEmptyFooter(Landroid/graphics/Canvas;Landroid/view/View;)V

    .line 170
    const-wide/16 v2, 0xfa

    invoke-virtual {p0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->postInvalidateDelayed(J)V

    .line 171
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 2
    .param p1, "changed"    # Z
    .param p2, "left"    # I
    .param p3, "top"    # I
    .param p4, "right"    # I
    .param p5, "bottom"    # I

    .line 154
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->content:Landroid/widget/FrameLayout;

    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->contentRect:Landroid/graphics/Rect;

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layoutAt(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 155
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->questsHit:Landroid/view/View;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->questsRect:Landroid/graphics/Rect;

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layoutAt(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 156
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->mapHit:Landroid/view/View;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->mapRect:Landroid/graphics/Rect;

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layoutAt(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 157
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingsHit:Landroid/view/View;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingsRect:Landroid/graphics/Rect;

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layoutAt(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 158
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dexHit:Landroid/view/View;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dexRect:Landroid/graphics/Rect;

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layoutAt(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 159
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hubHit:Landroid/view/View;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hubRect:Landroid/graphics/Rect;

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->layoutAt(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 160
    return-void
.end method

.method protected onMeasure(II)V
    .locals 4
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .line 141
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 142
    .local v0, "width":I
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 143
    .local v1, "height":I
    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->setMeasuredDimension(II)V

    .line 144
    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->calculateGeometry(II)V

    .line 145
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->content:Landroid/widget/FrameLayout;

    check-cast v2, Landroid/view/View;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->contentRect:Landroid/graphics/Rect;

    invoke-direct {p0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->measureExactly(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 146
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->questsHit:Landroid/view/View;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->questsRect:Landroid/graphics/Rect;

    invoke-direct {p0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->measureExactly(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 147
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->mapHit:Landroid/view/View;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->mapRect:Landroid/graphics/Rect;

    invoke-direct {p0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->measureExactly(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 148
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingsHit:Landroid/view/View;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->settingsRect:Landroid/graphics/Rect;

    invoke-direct {p0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->measureExactly(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 149
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dexHit:Landroid/view/View;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->dexRect:Landroid/graphics/Rect;

    invoke-direct {p0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->measureExactly(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 150
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hubHit:Landroid/view/View;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->hubRect:Landroid/graphics/Rect;

    invoke-direct {p0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->measureExactly(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 151
    return-void
.end method

.method private final isCastlevania()Z
    .locals 2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;
    move-result-object v0
    const-string v1, "castlevania_"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :native_adventure_hud
    const-string v1, "dragon_ball_z_legacy_of_goku_ii"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :native_adventure_hud
    const-string v1, "dragon_ball_z_legacy_of_goku"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :native_adventure_hud
    const-string v1, "metroid_fusion"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    :native_adventure_hud
    return v1
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->isMapOnly(Landroid/view/View;)Z
    move-result v0
    if-nez v0, :native_touch
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :native_touch
    const/4 v0, 0x1
    return v0
    :native_touch
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :map_touch_continue

    const/4 v0, 0x1

    return v0

    :map_touch_continue
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->key(Landroid/view/View;Landroid/view/KeyEvent;)Z
    move-result v0
    if-eqz v0, :content_key
    return v0
    :content_key
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    move-result v0
    return v0
.end method

.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->motion(Landroid/view/View;Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :content_motion
    return v0
    :content_motion
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
.end method
