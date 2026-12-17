.class public final Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
.super Landroid/view/View;
.source "FireRedTrackingView.kt"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;
.implements Lcom/chimeragaming/pixelnavigator/ui/BattleDexNavigationSource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$RenderState;,
        Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFireRedTrackingView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FireRedTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 5 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,1848:1\n1#2:1849\n295#3,2:1850\n295#3,2:1852\n2632#3,3:1854\n827#3:1857\n855#3,2:1858\n1863#3,2:1865\n2632#3,3:1867\n1734#3,3:1870\n1202#3,2:1873\n1230#3,4:1875\n827#3:1879\n855#3,2:1880\n774#3:1882\n865#3,2:1883\n827#3:1885\n855#3,2:1886\n2632#3,3:1888\n1863#3,2:1891\n1863#3,2:1897\n1202#3,2:1899\n1230#3,4:1901\n774#3:1907\n865#3,2:1908\n1863#3,2:1910\n1863#3,2:1916\n1557#3:1918\n1628#3,3:1919\n1782#3,4:1922\n1782#3,4:1926\n1557#3:1930\n1628#3,3:1931\n774#3:1934\n865#3,2:1935\n827#3:1937\n855#3,2:1938\n1782#3,4:1943\n1557#3:1947\n1628#3,3:1948\n1755#3,3:1951\n662#4:1860\n743#4,4:1861\n1317#4,2:1893\n1317#4,2:1895\n1317#4,2:1905\n1317#4,2:1912\n1317#4,2:1914\n3856#5:1940\n4374#5,2:1941\n*S KotlinDebug\n*F\n+ 1 FireRedTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView\n*L\n191#1:1850,2\n193#1:1852,2\n589#1:1854,3\n597#1:1857\n597#1:1858,2\n763#1:1865,2\n871#1:1867,3\n907#1:1870,3\n1170#1:1873,2\n1170#1:1875,4\n1174#1:1879\n1174#1:1880,2\n1181#1:1882\n1181#1:1883,2\n1185#1:1885\n1185#1:1886,2\n1192#1:1888,3\n1210#1:1891,2\n1307#1:1897,2\n1351#1:1899,2\n1351#1:1901,4\n1506#1:1907\n1506#1:1908,2\n1506#1:1910,2\n1569#1:1916,2\n1592#1:1918\n1592#1:1919,3\n1705#1:1922,4\n1707#1:1926,4\n1711#1:1930\n1711#1:1931,3\n1730#1:1934\n1730#1:1935,2\n1735#1:1937\n1735#1:1938,2\n1758#1:1943,4\n1770#1:1947\n1770#1:1948,3\n653#1:1951,3\n624#1:1860\n624#1:1861,4\n1273#1:1893,2\n1281#1:1895,2\n1356#1:1905,2\n1535#1:1912,2\n1548#1:1914,2\n1756#1:1940\n1756#1:1941,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00fa\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0018\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u0007\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0014\n\u0002\u0018\u0002\n\u0002\u0008\u001c\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0018\u0000 \u00d6\u00012\u00020\u00012\u00020\u00022\u00020\u0003:\u0004\u00d5\u0001\u00d6\u0001B\u0017\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0087\u0001\u001a\u00020*H\u0002J\t\u0010\u0088\u0001\u001a\u00020*H\u0002J\u000b\u0010\u0089\u0001\u001a\u0004\u0018\u00010FH\u0002J\u000b\u0010\u008a\u0001\u001a\u0004\u0018\u00010FH\u0002J\u0014\u0010\u008b\u0001\u001a\u0004\u0018\u00010F2\u0007\u0010\u008c\u0001\u001a\u00020\u0012H\u0002J\u0011\u0010\u008d\u0001\u001a\n\u0012\u0004\u0012\u00020[\u0018\u00010PH\u0002J\u0011\u0010\u008e\u0001\u001a\n\u0012\u0004\u0012\u00020[\u0018\u00010PH\u0002J\u001a\u0010\u008f\u0001\u001a\n\u0012\u0004\u0012\u00020[\u0018\u00010P2\u0007\u0010\u0090\u0001\u001a\u00020\u0012H\u0002J\u0014\u0010\u0091\u0001\u001a\u0004\u0018\u00010[2\u0007\u0010\u0092\u0001\u001a\u00020JH\u0002J\u0012\u0010\u0093\u0001\u001a\u00020\u00152\u0007\u0010\u0094\u0001\u001a\u00020FH\u0002J\t\u0010\u0095\u0001\u001a\u00020*H\u0002J\u0012\u0010\u0096\u0001\u001a\u00020k2\u0007\u0010\u0094\u0001\u001a\u00020FH\u0002J\u001b\u0010\u0097\u0001\u001a\u00020\u00152\u0007\u0010\u0094\u0001\u001a\u00020F2\u0007\u0010\u0098\u0001\u001a\u00020:H\u0002J\u0013\u0010\u0099\u0001\u001a\u00020*2\u0008\u0010\u009a\u0001\u001a\u00030\u009b\u0001H\u0014JF\u0010\u009c\u0001\u001a\u00020*2\u0008\u0010\u009a\u0001\u001a\u00030\u009b\u00012\u0007\u0010\u0094\u0001\u001a\u00020F2\r\u0010\u009d\u0001\u001a\u0008\u0012\u0004\u0012\u00020U0P2\u0007\u0010\u009e\u0001\u001a\u00020u2\u0007\u0010\u009f\u0001\u001a\u00020u2\u0007\u0010\u00a0\u0001\u001a\u00020uH\u0002Jc\u0010\u00a1\u0001\u001a\u00020*2\u0008\u0010\u009a\u0001\u001a\u00030\u009b\u00012\u0007\u0010\u00a2\u0001\u001a\u00020:2\t\u0010\u00a3\u0001\u001a\u0004\u0018\u00010:2\u0007\u0010\u00a4\u0001\u001a\u00020M2\u0007\u0010\u00a5\u0001\u001a\u00020M2\r\u0010\u009d\u0001\u001a\u0008\u0012\u0004\u0012\u00020U0P2\u0007\u0010\u00a6\u0001\u001a\u00020u2\u0007\u0010\u00a7\u0001\u001a\u00020u2\u0007\u0010\u00a0\u0001\u001a\u00020uH\u0002J\u001a\u0010\u00a8\u0001\u001a\u0004\u0018\u00010M2\u0007\u0010\u00a9\u0001\u001a\u00020MH\u0002\u00a2\u0006\u0003\u0010\u00aa\u0001J@\u0010\u00ab\u0001\u001a\u00020*2\u0008\u0010\u009a\u0001\u001a\u00030\u009b\u00012\u0007\u0010\u00a2\u0001\u001a\u00020:2\u0007\u0010\u00ac\u0001\u001a\u00020Q2\u0007\u0010\u00a6\u0001\u001a\u00020u2\u0007\u0010\u00a7\u0001\u001a\u00020u2\u0007\u0010\u00a0\u0001\u001a\u00020uH\u0002JI\u0010\u00ad\u0001\u001a\u00020*2\u0008\u0010\u009a\u0001\u001a\u00030\u009b\u00012\u0007\u0010\u00a2\u0001\u001a\u00020:2\u0007\u0010\u00ae\u0001\u001a\u00020M2\u0007\u0010\u00af\u0001\u001a\u00020M2\u0007\u0010\u00a6\u0001\u001a\u00020u2\u0007\u0010\u00a7\u0001\u001a\u00020u2\u0007\u0010\u00a0\u0001\u001a\u00020uH\u0002J.\u0010\u00b0\u0001\u001a\u00020*2\u0008\u0010\u009a\u0001\u001a\u00030\u009b\u00012\u0007\u0010\u00a6\u0001\u001a\u00020u2\u0007\u0010\u00a7\u0001\u001a\u00020u2\u0007\u0010\u00a0\u0001\u001a\u00020uH\u0002J=\u0010\u00b1\u0001\u001a\u00020*2\u0008\u0010\u009a\u0001\u001a\u00030\u009b\u00012\r\u0010\u009d\u0001\u001a\u0008\u0012\u0004\u0012\u00020U0P2\u0007\u0010\u00a6\u0001\u001a\u00020u2\u0007\u0010\u00a7\u0001\u001a\u00020u2\u0007\u0010\u00a0\u0001\u001a\u00020uH\u0002J\u0013\u0010\u00b2\u0001\u001a\u00020*2\u0008\u0010\u009a\u0001\u001a\u00030\u009b\u0001H\u0002J\u001e\u0010\u00b3\u0001\u001a\u00020*2\u0008\u0010\u009a\u0001\u001a\u00030\u009b\u00012\t\u0010\u0094\u0001\u001a\u0004\u0018\u00010FH\u0002J\u001c\u0010\u00b4\u0001\u001a\u00020*2\u0008\u0010\u009a\u0001\u001a\u00030\u009b\u00012\u0007\u0010\u00b5\u0001\u001a\u00020kH\u0002J\u0013\u0010\u00b6\u0001\u001a\u00020\u00152\u0008\u0010\u00b7\u0001\u001a\u00030\u00b8\u0001H\u0016J\u0012\u0010\u00b9\u0001\u001a\u00020*2\u0007\u0010\u00ba\u0001\u001a\u00020\u0015H\u0016J\t\u0010\u00bb\u0001\u001a\u00020uH\u0002J\t\u0010\u00bc\u0001\u001a\u00020uH\u0002J\t\u0010\u00bd\u0001\u001a\u00020kH\u0002J\t\u0010\u00be\u0001\u001a\u00020*H\u0016J\t\u0010\u00bf\u0001\u001a\u00020*H\u0002J\n\u0010\u00c0\u0001\u001a\u00030\u00c1\u0001H\u0016J\u000f\u0010\u00c2\u0001\u001a\u0008\u0012\u0004\u0012\u00020_0PH\u0002J\u0012\u0010\u00c3\u0001\u001a\u00020\u00152\u0007\u0010\u00c4\u0001\u001a\u00020:H\u0002J\u0007\u0010\u00c5\u0001\u001a\u00020\u0015J2\u0010\u00c6\u0001\u001a\u00020*2\'\u0010\u00c7\u0001\u001a\"\u0012\u0016\u0012\u00140M\u00a2\u0006\u000f\u0008\u00c8\u0001\u0012\n\u0008\u00c9\u0001\u0012\u0005\u0008\u0008(\u00ca\u0001\u0012\u0004\u0012\u00020*\u0018\u00010)H\u0016J\u0010\u0010\u00cb\u0001\u001a\t\u0012\u0005\u0012\u00030\u00cc\u00010PH\u0002J\u001e\u0010\u00cd\u0001\u001a\u00020\u00152\u0007\u0010\u00ca\u0001\u001a\u00020M2\n\u0010\u00ce\u0001\u001a\u0005\u0018\u00010\u00cf\u0001H\u0002J\t\u0010\u00d0\u0001\u001a\u00020*H\u0014J\u0012\u0010\u00d1\u0001\u001a\u00020u2\u0007\u0010\u00b5\u0001\u001a\u00020uH\u0002J\u0012\u0010\u00d2\u0001\u001a\u00020u2\u0007\u0010\u00b5\u0001\u001a\u00020uH\u0002J\u0012\u0010\u00d3\u0001\u001a\u00020M2\u0007\u0010\u00d4\u0001\u001a\u00020MH\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0013R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0016\u001a\u0004\u0018\u00010\u0012X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0013R\u000e\u0010\u0017\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u001bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001e\u001a\u0004\u0018\u00010\u001fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020!X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020#X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020%X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010(\u001a\u0010\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020*\u0018\u00010)X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010+\u001a\u0004\u0018\u00010,X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010-\u001a\u0004\u0018\u00010.X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010/\u001a\u0004\u0018\u000100X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u000102X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u00103\u001a\u0004\u0018\u000104X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00105\u001a\u000206X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00107\u001a\u000208X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0018\u00109\u001a\n ;*\u0004\u0018\u00010:0:X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010<R\u0018\u0010=\u001a\n ;*\u0004\u0018\u00010>0>X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010?R\u0018\u0010@\u001a\n ;*\u0004\u0018\u00010>0>X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010?R\u000e\u0010A\u001a\u00020BX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010C\u001a\u00020DX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010E\u001a\u0004\u0018\u00010FX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010G\u001a\u0004\u0018\u00010FX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010H\u001a\u0004\u0018\u00010:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010I\u001a\u0004\u0018\u00010JX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010K\u001a\u0004\u0018\u00010:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010L\u001a\u00020MX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010N\u001a\u00020MX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010O\u001a\u0008\u0012\u0004\u0012\u00020Q0PX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010R\u001a\u0004\u0018\u00010SX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010T\u001a\u0008\u0012\u0004\u0012\u00020U0PX\u0082\u000e\u00a2\u0006\u0002\n\u0000R&\u0010V\u001a\u001a\u0012\u0004\u0012\u00020M\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020M\u0012\u0004\u0012\u00020M0X0WX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010Y\u001a\u0004\u0018\u00010:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010Z\u001a\u0008\u0012\u0004\u0012\u00020[0PX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\\\u001a\u00020]X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010^\u001a\u0008\u0012\u0004\u0012\u00020_0PX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010`\u001a\u0008\u0012\u0004\u0012\u00020_0PX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010a\u001a\u0008\u0012\u0004\u0012\u00020b0PX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010c\u001a\u0004\u0018\u00010dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010e\u001a\u0004\u0018\u00010fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010g\u001a\u0008\u0012\u0004\u0012\u00020h0PX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010i\u001a\u00020MX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010j\u001a\u00020kX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010l\u001a\u0004\u0018\u00010kX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010m\u001a\u0004\u0018\u00010MX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010nR\u0010\u0010o\u001a\u0004\u0018\u00010kX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010p\u001a\u0010\u0012\u0004\u0012\u00020M\u0012\u0004\u0012\u00020M\u0018\u00010XX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010q\u001a\u0010\u0012\u0004\u0012\u00020M\u0012\u0004\u0012\u00020M\u0018\u00010XX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010r\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010s\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010t\u001a\u00020uX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010v\u001a\u00020uX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010w\u001a\u00020uX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010x\u001a\u00020uX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010y\u001a\u00020uX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010z\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010{\u001a\n\u0012\u0004\u0012\u00020M\u0018\u00010PX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010|\u001a\u00020MX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010}\u001a\u0010\u0012\u0004\u0012\u00020M\u0012\u0004\u0012\u00020*\u0018\u00010)X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010~\u001a\u0008\u0012\u0004\u0012\u00020h0PX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u007f\u001a\u00020MX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000f\u0010\u0080\u0001\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000f\u0010\u0081\u0001\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000f\u0010\u0082\u0001\u001a\u00020MX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0083\u0001\u001a\u00030\u0084\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0085\u0001\u001a\u00030\u0086\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u00d7\u0001"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;",
        "Landroid/view/View;",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;",
        "Lcom/chimeragaming/pixelnavigator/ui/BattleDexNavigationSource;",
        "context",
        "Landroid/content/Context;",
        "config",
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;",
        "<init>",
        "(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;)V",
        "assetPack",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "locationClient",
        "stateReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;",
        "resolvedLazarusSaveBlockPointer",
        "",
        "Ljava/lang/Long;",
        "lazarusPointerScanFinished",
        "",
        "resolvedLazarusPartyAddress",
        "lazarusPartyScanFinished",
        "playerSpriteReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;",
        "assetCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;",
        "rogueFollowerSpriteReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;",
        "sceneReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;",
        "partyReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;",
        "badgeReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;",
        "itemStateReader",
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;",
        "flagReader",
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;",
        "shinyStarterPoller",
        "Lkotlin/Function1;",
        "",
        "encounterSurfaceReader",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;",
        "caughtReader",
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;",
        "battleDexMetadata",
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;",
        "runtimeMapReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;",
        "battleDexReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;",
        "battleDexPanel",
        "Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;",
        "possibleCatchesPanel",
        "Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;",
        "hiddenItemIcon",
        "Landroid/graphics/Bitmap;",
        "kotlin.jvm.PlatformType",
        "Landroid/graphics/Bitmap;",
        "worker",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "locationWorker",
        "renderLock",
        "",
        "paint",
        "Landroid/graphics/Paint;",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
        "rawLocation",
        "mapBitmap",
        "mapPaletteRefs",
        "",
        "objectLayerBitmap",
        "objectLayerLeft",
        "",
        "objectLayerTop",
        "mapObjects",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;",
        "flags",
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;",
        "mapSprites",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
        "lastKnownObjectPositions",
        "",
        "Lkotlin/Pair;",
        "playerBitmap",
        "party",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
        "badges",
        "",
        "mapItems",
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;",
        "unclaimedMapItems",
        "encounters",
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;",
        "encounterSurface",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
        "caughtSnapshot",
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;",
        "battleOpponents",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;",
        "battleVisualMisses",
        "message",
        "",
        "loadedMapPath",
        "liveMapPaletteSignature",
        "Ljava/lang/Integer;",
        "loadedObjectLayerPath",
        "loadedDataMap",
        "lastKnownObjectMap",
        "pollNumber",
        "embeddedHud",
        "mapZoom",
        "",
        "mapPanX",
        "mapPanY",
        "lastTouchX",
        "lastTouchY",
        "panning",
        "lastCenteredPlayer",
        "selectedOpponent",
        "onBattleDexSpeciesSelected",
        "pendingBattleOpponents",
        "pendingBattleConfirmations",
        "overworldPlayerDetected",
        "gameplayStarted",
        "pollsWithoutPlayer",
        "scaleDetector",
        "Landroid/view/ScaleGestureDetector;",
        "gestureDetector",
        "Landroid/view/GestureDetector;",
        "pollLocation",
        "pollDetails",
        "readLocation",
        "readLazarusLocation",
        "readLocationFromSaveBlockPointer",
        "pointerAddress",
        "readSaveBackedPartyOrNull",
        "readLazarusPartyOrNull",
        "readLazarusParty",
        "address",
        "inspectLazarusPartyRecord",
        "bytes",
        "loadMap",
        "current",
        "refreshLiveBackgroundPalette",
        "mapRelativePath",
        "isLocationInsideMap",
        "map",
        "onDraw",
        "canvas",
        "Landroid/graphics/Canvas;",
        "drawSprites",
        "currentSprites",
        "left",
        "top",
        "scale",
        "drawRomObjectLayer",
        "baseMap",
        "layer",
        "layerLeft",
        "layerTop",
        "mapLeft",
        "mapTop",
        "authoredFacingDirection",
        "movementType",
        "(I)Ljava/lang/Integer;",
        "restoreObjectFromBase",
        "objectEvent",
        "restoreTileFromBase",
        "x",
        "y",
        "drawHiddenItems",
        "drawItemPulses",
        "drawEncounterPanel",
        "drawHeader",
        "drawCentered",
        "value",
        "onTouchEvent",
        "event",
        "Landroid/view/MotionEvent;",
        "setHudEmbedded",
        "enabled",
        "minimumMapZoom",
        "defaultMapZoom",
        "mapViewMode",
        "onCompanionSettingsChanged",
        "resetMapViewport",
        "hudTelemetry",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;",
        "currentUnclaimedMapItems",
        "isUsablePlayerFrame",
        "bitmap",
        "hasDetectedGame",
        "setOnBattleDexSpeciesSelected",
        "listener",
        "Lkotlin/ParameterName;",
        "name",
        "speciesId",
        "battleEntries",
        "Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;",
        "isCaught",
        "species",
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;",
        "onDetachedFromWindow",
        "dp",
        "sp",
        "mariomonStaticGraphicsId",
        "graphicsId",
        "RenderState",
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
.field private static final BATTLE_STATE_AUTHORITATIVE_GAMES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final BATTLE_VISUAL_MISS_LIMIT:I = 0x64
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$Companion;

.field public static final GBA_BG_PALETTE_ADDRESS:J = 0x5000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GBA_BG_PALETTE_BYTES:I = 0x200
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final LAZARUS_FROAKIE_NAME:[B

.field private static final LAZARUS_SUBSTRUCTURE_ORDERS:[[I

.field public static final MAP_TILE_SIZE:I = 0x10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_MAP_ZOOM:F = 5.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

.field private final assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

.field private final badgeReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;

.field private volatile badges:[Z

.field private final battleDexMetadata:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;

.field private final battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

.field private final battleDexReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

.field private volatile battleOpponents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;",
            ">;"
        }
    .end annotation
.end field

.field private battleVisualMisses:I

.field private final caughtReader:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;

.field private volatile caughtSnapshot:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

.field private embeddedHud:Z

.field private isEclat:Z

.field private isTreJohto:Z

.field private volatile treMotionReady:Z

.field private volatile treLastMotionInvalidateAt:J

.field private volatile treMotionX:F

.field private volatile treMotionY:F

.field private treMotionGroup:I

.field private treMotionNumber:I

.field private treNativeMotion:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;

.field private treFastPollCount:I

.field private eclatMotionReady:Z

.field private eclatMotionGroup:I

.field private eclatMotionNumber:I

.field private eclatMotionX:F

.field private eclatMotionY:F

.field private eclatPlayerMotion:Lcom/chimeragaming/pixelnavigator/games/generic/EclatMotionState;

.field private volatile eclatOam:[B

.field private volatile eclatOamSample:Lcom/chimeragaming/pixelnavigator/ui/EclatOamSample;

.field private eclatNativeMotion:Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;
.field private eclatFastPollCount:I

.field private eclatNpcPositions:Landroid/util/SparseArray;

.field private eclatNpcGroup:I

.field private eclatNpcNumber:I

.field private volatile encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

.field private final encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

.field private volatile encounters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;",
            ">;"
        }
    .end annotation
.end field

.field private final flagReader:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;

.field private volatile flags:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;

.field private gameplayStarted:Z

.field private final gestureDetector:Landroid/view/GestureDetector;

.field private final hiddenItemIcon:Landroid/graphics/Bitmap;

.field private final itemStateReader:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;

.field private lastCenteredPlayer:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private lastKnownObjectMap:Lkotlin/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private volatile lastKnownObjectPositions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private lastTouchX:F

.field private lastTouchY:F

.field private volatile lazarusPartyScanFinished:Z

.field private volatile lazarusPointerScanFinished:Z

.field private liveMapPaletteSignature:Ljava/lang/Integer;

.field private loadedDataMap:Lkotlin/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private loadedMapPath:Ljava/lang/String;

.field private loadedObjectLayerPath:Ljava/lang/String;

.field private volatile location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

.field private final locationClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final locationWorker:Ljava/util/concurrent/ScheduledExecutorService;

.field private volatile mapBitmap:Landroid/graphics/Bitmap;

.field private volatile mapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;",
            ">;"
        }
    .end annotation
.end field

.field private volatile mapObjects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;",
            ">;"
        }
    .end annotation
.end field

.field private volatile mapPaletteRefs:[B

.field private mapPanX:F

.field private mapPanY:F

.field private volatile mapSprites:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;"
        }
    .end annotation
.end field

.field private mapZoom:F

.field private volatile message:Ljava/lang/String;

.field private volatile objectLayerBitmap:Landroid/graphics/Bitmap;

.field private volatile objectLayerLeft:I

.field private volatile objectLayerTop:I

.field private onBattleDexSpeciesSelected:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private overworldPlayerDetected:Z

.field private final paint:Landroid/graphics/Paint;

.field private panning:Z

.field private volatile party:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
            ">;"
        }
    .end annotation
.end field

.field private final partyReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

.field private pendingBattleConfirmations:I

.field private pendingBattleOpponents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;",
            ">;"
        }
    .end annotation
.end field

.field private volatile playerBitmap:Landroid/graphics/Bitmap;

.field private final playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

.field private pollNumber:J

.field private pollsWithoutPlayer:I

.field private final possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

.field private volatile rawLocation:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

.field private final renderLock:Ljava/lang/Object;

.field private volatile resolvedLazarusPartyAddress:Ljava/lang/Long;

.field private volatile resolvedLazarusSaveBlockPointer:Ljava/lang/Long;

.field private final rogueFollowerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;

.field private final runtimeMapReader:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;

.field private final scaleDetector:Landroid/view/ScaleGestureDetector;

.field private final sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

.field private selectedOpponent:I

.field private final shinyStarterPoller:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;

.field private volatile unclaimedMapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;",
            ">;"
        }
    .end annotation
.end field

.field private final worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method public static synthetic $r8$lambda$3RLlnzjgWzFbRgQn6G8EYVdWJt4(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)V
    .locals 3

    :try_start_poll_location
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollLocation()V
    :try_end_poll_location
    .catch Ljava/lang/Throwable; {:try_start_poll_location .. :try_end_poll_location} :poll_location_error

    return-void

    :poll_location_error
    move-exception v0
    const-string v1, "PixelNavigator"
    const-string v2, "Location poll failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method

.method public static synthetic $r8$lambda$3rauMchHFIZ0F5lh_mWyu3LazgQ(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawRomObjectLayer$lambda$101(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$4dQq82j5Ir_19Vbmg-8SDDu9aVs(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;I)Landroid/graphics/Bitmap;
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader$lambda$1(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$6FX9qfVRqS0G9zXszTw9Xucain8(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawItemPulses$lambda$108(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$7LOAM6K7TU8gH8bN3hYaAe2DmSU(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollDetails$lambda$43(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$AWHJ5GevlGPLZ4ZRepfVhusIoVI(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;II)Landroid/graphics/Bitmap;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader$lambda$2(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$CaXzyrkRIz3BbROm0fo1RUj83JM(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawRomObjectLayer$lambda$83(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$E1jKu3aG9tyrg1Dike-q-mdcOaw(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollDetails$lambda$40(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$EBto7ipRkreLvyT_lDePE6yzfnI(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawItemPulses$lambda$110(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$EgZRa5L1nzJrPXrPSA9QFtOBmTI(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollDetails$lambda$37$lambda$35(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$H2MBKADu6QumVo-hd1l04CVFyls(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Landroid/graphics/Bitmap;Ljava/lang/String;[B)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->refreshLiveBackgroundPalette$lambda$72(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Landroid/graphics/Bitmap;Ljava/lang/String;[B)V

    return-void
.end method

.method public static synthetic $r8$lambda$HG7pD5EHlZLpMDtX4CXhA7tKbew(Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->shinyStarterPoller$lambda$8$lambda$7(Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Oc-3fKdPYKqTsFcC-XXqonzvOqE(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawRomObjectLayer$lambda$93(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$PM8LD9z7wwZBaJO7o-MAtdVq_3U(ZLjava/util/Set;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawRomObjectLayer$lambda$85(ZLjava/util/Set;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$P_qKxzGLzNPLoEEOPIeR1xSX5Uw(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)I
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawRomObjectLayer$lambda$88(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$QyyBySNdE_Kd5G9N2j9XHsQUQjQ(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawRomObjectLayer$lambda$90(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$SObZ3BAR5gg0zlDBchcRZ_RBTDg(Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->shinyStarterPoller$lambda$14$lambda$13(Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VrQ7910XsZEKZD-0k7jyxx3D33A(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawItemPulses$lambda$111(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Yn1aCfYjkJcWjgC55VBjrJoTXVA(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;)Lkotlin/Pair;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawItemPulses$lambda$109(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_Xa82c3Pcwz3fHx-jVrS9ord3Xg(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawRomObjectLayer$lambda$92(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$cNxv_BQV1ZouUGdSlvryhbmjvbo(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)V
    .locals 3

    :try_start_poll_details
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollDetails()V
    :try_end_poll_details
    .catch Ljava/lang/Throwable; {:try_start_poll_details .. :try_end_poll_details} :poll_details_error

    return-void

    :poll_details_error
    move-exception v0
    const-string v1, "PixelNavigator"
    const-string v2, "Map poll failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method

.method public static synthetic $r8$lambda$dkirIAyCtldT-SFm0pyDcNxXsxM(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawRomObjectLayer$lambda$89(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$hllVBg0NZ9YWjP0bl6q4-qOFx6c(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawRomObjectLayer$lambda$97(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$pkP956HnMBrQv_ab2SREg92k3jU(Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->shinyStarterPoller$lambda$10$lambda$9(Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$poQuli332IlF-KHhOF_HBhdpkVU(Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->shinyStarterPoller$lambda$6$lambda$5(Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$syIoztj3LazXjroSMPNw5ucq7fQ(Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->shinyStarterPoller$lambda$16$lambda$15(Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$t0cibK1D9pk9wylBZ5i9MhGGa7U(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawRomObjectLayer$lambda$87(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$taOkt59uoBjq7SQMvvlZZhfcK1w(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Lkotlin/Pair;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->currentUnclaimedMapItems$lambda$125(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$tmlaYoIbqTcpxk6IiiDuy2ejVKo(Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->shinyStarterPoller$lambda$12$lambda$11(Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$v1oB7AsWktavxuP5vKCtx2XwIW8(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->currentUnclaimedMapItems$lambda$124(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$vGRhDyMRnBKrl9frBKcEfO6URBA(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawRomObjectLayer$lambda$91(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$wRSvasmuM6tJvvNZkqKUNfAfde0(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollDetails$lambda$42(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$xfw371p3loExKUn8kJdme0QOlII(Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawRomObjectLayer$lambda$102(Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$y3ouaiKy_7GwNA4EL7DTcMgYAC8(ZZLcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawItemPulses$lambda$106(ZZLcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$yL5hVxA713_l_85lTzsL9h9g0V0(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawRomObjectLayer$lambda$94(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 30

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->Companion:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$Companion;

    .line 1820
    nop

    .line 1821
    const/4 v0, 0x4

    const/4 v7, 0x6

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "mariomon"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 1822
    const-string v2, "pokemon_emerald_rogue"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 1821
    nop

    .line 1823
    const-string v2, "pokemon_hyper_emerald"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "pokemon_dreamstone_mysteries"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "pokemon_elite_redux"

    aput-object v2, v1, v0

    const-string v2, "pokemon_team_rocket_edition_dragonsden"

    const/4 v7, 0x5

    aput-object v2, v1, v7


    .line 1821
    nop

    .line 1820
    invoke-static {v1}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->BATTLE_STATE_AUTHORITATIVE_GAMES:Ljava/util/Set;

    .line 1825
    nop

    .line 1826
    const/4 v0, 0x3

    filled-new-array {v3, v4, v5, v0}, [I

    move-result-object v6

    filled-new-array {v3, v4, v0, v5}, [I

    move-result-object v7

    filled-new-array {v3, v5, v4, v0}, [I

    move-result-object v8

    filled-new-array {v3, v5, v0, v4}, [I

    move-result-object v9

    .line 1827
    filled-new-array {v3, v0, v4, v5}, [I

    move-result-object v10

    .line 1826
    nop

    .line 1827
    filled-new-array {v3, v0, v5, v4}, [I

    move-result-object v11

    .line 1826
    nop

    .line 1827
    filled-new-array {v4, v3, v5, v0}, [I

    move-result-object v12

    .line 1826
    nop

    .line 1827
    filled-new-array {v4, v3, v0, v5}, [I

    move-result-object v13

    .line 1826
    nop

    .line 1828
    filled-new-array {v4, v5, v3, v0}, [I

    move-result-object v14

    .line 1826
    nop

    .line 1828
    filled-new-array {v4, v5, v0, v3}, [I

    move-result-object v15

    .line 1826
    nop

    .line 1828
    filled-new-array {v4, v0, v3, v5}, [I

    move-result-object v16

    .line 1826
    nop

    .line 1828
    filled-new-array {v4, v0, v5, v3}, [I

    move-result-object v17

    .line 1826
    nop

    .line 1829
    filled-new-array {v5, v3, v4, v0}, [I

    move-result-object v18

    .line 1826
    nop

    .line 1829
    filled-new-array {v5, v3, v0, v4}, [I

    move-result-object v19

    .line 1826
    nop

    .line 1829
    filled-new-array {v5, v4, v3, v0}, [I

    move-result-object v20

    .line 1826
    nop

    .line 1829
    filled-new-array {v5, v4, v0, v3}, [I

    move-result-object v21

    .line 1826
    nop

    .line 1830
    filled-new-array {v5, v0, v3, v4}, [I

    move-result-object v22

    .line 1826
    nop

    .line 1830
    filled-new-array {v5, v0, v4, v3}, [I

    move-result-object v23

    .line 1826
    nop

    .line 1830
    filled-new-array {v0, v3, v4, v5}, [I

    move-result-object v24

    .line 1826
    nop

    .line 1830
    filled-new-array {v0, v3, v5, v4}, [I

    move-result-object v25

    .line 1826
    nop

    .line 1831
    filled-new-array {v0, v4, v3, v5}, [I

    move-result-object v26

    .line 1826
    nop

    .line 1831
    filled-new-array {v0, v4, v5, v3}, [I

    move-result-object v27

    .line 1826
    nop

    .line 1831
    filled-new-array {v0, v5, v3, v4}, [I

    move-result-object v28

    .line 1826
    nop

    .line 1831
    filled-new-array {v0, v5, v4, v3}, [I

    move-result-object v29

    filled-new-array/range {v6 .. v29}, [[I

    move-result-object v0

    .line 1826
    nop

    .line 1825
    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->LAZARUS_SUBSTRUCTURE_ORDERS:[[I

    .line 1833
    nop

    .line 1834
    nop

    .line 1835
    nop

    .line 1834
    nop

    .line 1835
    nop

    .line 1834
    nop

    .line 1835
    const/4 v0, 0x7

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    .line 1834
    nop

    .line 1833
    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->LAZARUS_FROAKIE_NAME:[B

    return-void

    :array_0
    .array-data 1
        -0x40t
        -0x1at
        -0x1dt
        -0x2bt
        -0x21t
        -0x23t
        -0x27t
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;)V
    .locals 66
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "config"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "context"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "config"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 65
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    .line 76
    sget-object v3, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 77
    new-instance v3, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x3

    invoke-direct {v3, v4, v5, v6, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 78
    new-instance v3, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v3, v4, v5, v6, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->locationClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 79
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;

    .line 80
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->locationClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 81
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v9

    .line 82
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveLocationXOffset()I

    move-result v11

    .line 83
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveLocationYOffset()I

    move-result v12

    .line 84
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveLocationMapGroupOffset()I

    move-result v13

    .line 85
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveLocationMapNumberOffset()I

    move-result v14

    .line 86
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveLocationMapLayoutIdOffset()Ljava/lang/Integer;

    move-result-object v15

    .line 79
    move-object v7, v3

    invoke-direct/range {v7 .. v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JIIIILjava/lang/Integer;)V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;

    .line 92
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    .line 93
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 94
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSceneLayout()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    move-result-object v7

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getMatchPlayerAtScreenCenter()Z

    move-result v7

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v8

    const-string v9, "pokemon_elite_redux"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :elite_player_sprite_mode_done

    const/4 v7, 0x0

    :elite_player_sprite_mode_done

    .line 92
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v8

    const-string v9, "pokemon_palimpsest"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    invoke-direct {v3, v4, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;ZZ)V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v8

    const-string v9, "pokemon_emerald_seaglass"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {v3, v8}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->setPreferHigherCenterSprite(Z)V

    .line 96
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v1, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;-><init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;)V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    .line 98
    nop

    .line 97
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    .line 98
    nop

    .line 1849
    move-object v4, v3

    .local v4, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;
    const/4 v7, 0x0

    .line 98
    .local v7, "$i$a$-takeIf-FireRedTrackingView$rogueFollowerSpriteReader$1":I
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v8

    const-string v9, "pokemon_emerald_rogue"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    .end local v4    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;
    .end local v7    # "$i$a$-takeIf-FireRedTrackingView$rogueFollowerSpriteReader$1":I
    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    move-object v3, v5

    :goto_0
    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->rogueFollowerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;

    .line 116
    nop

    .line 99
    nop

    .line 100
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 101
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->hasOverworldSprites()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 102
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSceneLayout()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    move-result-object v12

    const/16 v64, 0x3fff

    const/16 v65, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const-wide/16 v48, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const-wide/16 v55, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const-wide/16 v60, 0x0

    const/16 v62, 0x0

    const/16 v63, -0x801

    invoke-static/range {v12 .. v65}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;JIIIZIIIIILjava/lang/Integer;ZZLjava/util/Set;Ljava/util/Set;ZZZZZZZFZZZZLjava/lang/Integer;ZIZLcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaPaletteCorrection;ZLjava/lang/Long;JILjava/lang/Long;IIZJLjava/lang/Long;ZLjava/lang/Integer;JIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    move-result-object v3

    move-object v12, v3

    goto :goto_1

    .line 103
    :cond_1
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSceneLayout()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    move-result-object v3

    move-object v12, v3

    .line 116
    :goto_1
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v13, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)V

    .line 109
    nop

    .line 110
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "pokemon_hyper_emerald"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const-string v7, "pokemon_wishes_of_tomorrow"

    if-nez v3, :cond_3

    .line 111
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_2

    .line 114
    :cond_2
    move-object v14, v5

    goto :goto_3

    .line 116
    :cond_3
    :goto_2
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)V

    move-object v14, v3

    .line 115
    :goto_3
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->rogueFollowerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;

    if-eqz v3, :cond_4

    .line 1849
    nop

    .local v3, "reader":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;
    const/4 v8, 0x0

    .line 115
    .local v8, "$i$a$-let-FireRedTrackingView$sceneReader$3":I
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$sceneReader$3$1;

    invoke-direct {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$sceneReader$3$1;-><init>(Ljava/lang/Object;)V

    check-cast v10, Lkotlin/reflect/KFunction;

    .end local v3    # "reader":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;
    .end local v8    # "$i$a$-let-FireRedTrackingView$sceneReader$3":I
    goto :goto_4

    :cond_4
    move-object v10, v5

    :goto_4
    move-object v15, v10

    check-cast v15, Lkotlin/jvm/functions/Function2;

    .line 99
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

    move-object v10, v3

    invoke-direct/range {v10 .. v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;)V

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v8
    const-string v10, "pokemon_eclat_pourpre"
    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    iput-boolean v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isEclat:Z
    invoke-virtual {v3, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->setSwapMapIds(Z)V

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v8
    const-string v10, "pokemon_team_rocket_edition_dragonsden"
    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    iput-boolean v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isTreJohto:Z

    .line 116
    nop

    .line 1849
    move-object v8, v3

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;
    const/4 v10, 0x0

    .line 116
    .local v10, "$i$a$-takeIf-FireRedTrackingView$sceneReader$4":I
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSceneSpritesSupported()Z

    move-result v8

    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;
    .end local v10    # "$i$a$-takeIf-FireRedTrackingView$sceneReader$4":I
    if-eqz v8, :cond_5

    goto :goto_5

    :cond_5
    move-object v3, v5

    :goto_5
    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

    .line 117
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    .line 118
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 119
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyCountAddress()J

    move-result-wide v12

    .line 120
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyAddress()J

    move-result-wide v14

    .line 121
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySlotSize()I

    move-result v16

    .line 122
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyFormat()Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    move-result-object v17

    .line 123
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyChecksumRequired()Z

    move-result v18

    .line 117
    move-object v10, v3

    invoke-direct/range {v10 .. v18}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;Z)V

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v8
    iput-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->gameId:Ljava/lang/String;

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->partyReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    .line 125
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;

    .line 126
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 127
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v21

    .line 128
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getFlagsOffset()J

    move-result-wide v23

    .line 129
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getFirstBadgeFlag()I

    move-result v25

    .line 130
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getBadgeFlags()[I

    move-result-object v26

    .line 131
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getBadgeRequirements()Ljava/util/List;

    move-result-object v27

    .line 125
    move-object/from16 v19, v3

    move-object/from16 v20, v8

    invoke-direct/range {v19 .. v27}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJI[ILjava/util/List;)V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->badgeReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;

    .line 133
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;

    .line 134
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 135
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v12

    .line 136
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getFlagsOffset()J

    move-result-wide v14

    .line 137
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getHiddenItemFlagStart()I

    move-result v16

    .line 133
    move-object v10, v3

    invoke-direct/range {v10 .. v16}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJI)V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->itemStateReader:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;

    .line 139
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;

    .line 140
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 141
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v19

    .line 142
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getFlagsOffset()J

    move-result-wide v21

    .line 139
    move-object/from16 v17, v3

    move-object/from16 v18, v8

    invoke-direct/range {v17 .. v22}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJ)V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;

    .line 144
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getShinyStarterMode()Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;

    move-result-object v3

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/ShinyStarterMode;->ordinal()I

    move-result v3

    aget v3, v8, v3

    packed-switch v3, :pswitch_data_0

    new-instance v3, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v3}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v3

    .line 179
    :pswitch_0
    move-object v10, v5

    goto/16 :goto_6

    .line 172
    :pswitch_1
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;

    .line 173
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 174
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v12

    .line 175
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyCountAddress()J

    move-result-wide v14

    .line 176
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyAddress()J

    move-result-wide v16

    .line 177
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySlotSize()I

    move-result v18

    .line 172
    move-object v10, v3

    invoke-direct/range {v10 .. v18}, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJJI)V

    .line 178
    nop

    .line 1849
    nop

    .local v3, "enforcer":Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;
    const/4 v8, 0x0

    .line 178
    .local v8, "$i$a$-let-FireRedTrackingView$shinyStarterPoller$6":I
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda9;

    invoke-direct {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda9;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;)V

    .end local v3    # "enforcer":Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;
    .end local v8    # "$i$a$-let-FireRedTrackingView$shinyStarterPoller$6":I
    goto/16 :goto_6

    .line 170
    :pswitch_2
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer;

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v3, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    .line 171
    nop

    .line 1849
    nop

    .local v3, "enforcer":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer;
    const/4 v8, 0x0

    .line 171
    .local v8, "$i$a$-let-FireRedTrackingView$shinyStarterPoller$5":I
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda8;

    invoke-direct {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda8;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer;)V

    .end local v3    # "enforcer":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer;
    .end local v8    # "$i$a$-let-FireRedTrackingView$shinyStarterPoller$5":I
    goto/16 :goto_6

    .line 163
    :pswitch_3
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;

    .line 164
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 165
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyCountAddress()J

    move-result-wide v13

    .line 166
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyAddress()J

    move-result-wide v15

    .line 167
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySlotSize()I

    move-result v17

    .line 168
    nop

    .line 163
    const/16 v18, 0x1

    move-object v11, v3

    invoke-direct/range {v11 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJIZ)V

    .line 169
    nop

    .line 1849
    nop

    .local v3, "enforcer":Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;
    const/4 v8, 0x0

    .line 169
    .local v8, "$i$a$-let-FireRedTrackingView$shinyStarterPoller$4":I
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda7;

    invoke-direct {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda7;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;)V

    .end local v3    # "enforcer":Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;
    .end local v8    # "$i$a$-let-FireRedTrackingView$shinyStarterPoller$4":I
    goto/16 :goto_6

    .line 157
    :pswitch_4
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;

    .line 158
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 159
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyCountAddress()J

    move-result-wide v13

    .line 160
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyAddress()J

    move-result-wide v15

    .line 161
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySlotSize()I

    move-result v17

    .line 157
    const/16 v19, 0x10

    const/16 v20, 0x0

    const/16 v18, 0x0

    move-object v11, v3

    invoke-direct/range {v11 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJIZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v8
    const-string v12, "pokemon_palimpsest"
    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :palimpsest_starter_level_ready
    const/16 v8, 0x1a
    invoke-virtual {v3, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;->setMaxStarterLevel(I)V
    :palimpsest_starter_level_ready

    .line 162
    nop

    .line 1849
    nop

    .restart local v3    # "enforcer":Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;
    const/4 v8, 0x0

    .line 162
    .local v8, "$i$a$-let-FireRedTrackingView$shinyStarterPoller$3":I
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda6;

    invoke-direct {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;)V

    .end local v3    # "enforcer":Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;
    .end local v8    # "$i$a$-let-FireRedTrackingView$shinyStarterPoller$3":I
    goto :goto_6

    .line 151
    :pswitch_5
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;

    .line 152
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 153
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyCountAddress()J

    move-result-wide v13

    .line 154
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyAddress()J

    move-result-wide v15

    .line 155
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySlotSize()I

    move-result v17

    .line 151
    const/16 v20, 0x30

    const/16 v21, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v11, v3

    invoke-direct/range {v11 .. v21}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILjava/util/Set;Ljava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 156
    nop

    .line 1849
    nop

    .local v3, "enforcer":Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;
    const/4 v8, 0x0

    .line 156
    .local v8, "$i$a$-let-FireRedTrackingView$shinyStarterPoller$2":I
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;)V

    .end local v3    # "enforcer":Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;
    .end local v8    # "$i$a$-let-FireRedTrackingView$shinyStarterPoller$2":I
    goto :goto_6

    .line 145
    :pswitch_6
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;

    .line 146
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 147
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyCountAddress()J

    move-result-wide v13

    .line 148
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyAddress()J

    move-result-wide v15

    .line 149
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySlotSize()I

    move-result v17

    .line 145
    const/16 v19, 0x10

    const/16 v20, 0x0

    const/16 v18, 0x0

    move-object v11, v3

    invoke-direct/range {v11 .. v20}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 150
    nop

    .line 1849
    nop

    .local v3, "enforcer":Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;
    const/4 v8, 0x0

    .line 150
    .local v8, "$i$a$-let-FireRedTrackingView$shinyStarterPoller$1":I
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;)V

    .line 144
    .end local v3    # "enforcer":Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;
    .end local v8    # "$i$a$-let-FireRedTrackingView$shinyStarterPoller$1":I
    :goto_6
    iput-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->shinyStarterPoller:Lkotlin/jvm/functions/Function1;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v8, "pokemon_hearth"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :hearth_shiny_poller_ready

    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->shinyStarterPoller:Lkotlin/jvm/functions/Function1;

    :hearth_shiny_poller_ready

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v3
    const-string v8, "pokemon_water_blue"
    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :water_blue_shiny_poller_ready

    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyCountAddress()J
    move-result-wide v12
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyAddress()J
    move-result-wide v14
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySlotSize()I
    move-result v16
    invoke-direct/range {v10 .. v16}, Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJI)V
    iput-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->shinyStarterPoller:Lkotlin/jvm/functions/Function1;

    :water_blue_shiny_poller_ready

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v3
    const-string v8, "pokemon_monomyth"
    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :monomyth_shiny_poller_ready
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->starterPoller(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Lkotlin/jvm/functions/Function1;
    iput-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->shinyStarterPoller:Lkotlin/jvm/functions/Function1;

    :monomyth_shiny_poller_ready

    .line 190
    nop

    .line 181
    new-instance v3, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    .line 182
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 183
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getEncounterMapHeaderAddress()J

    move-result-wide v13

    .line 184
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getEncounterPrimaryMetatileCount()I

    move-result v15

    .line 185
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getEncounterMetatileMask()I

    move-result v16

    .line 186
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getEncounterTilesetFormat()Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    move-result-object v17

    .line 187
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getEncounterLandBehaviors()Ljava/util/Set;

    move-result-object v18

    .line 188
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getEncounterAdjacentFishingSupported()Z

    move-result v19

    .line 189
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getEncounterFishingRequiresFacing()Z

    move-result v20

    .line 181
    move-object v11, v3

    invoke-direct/range {v11 .. v20}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JIILcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;Ljava/util/Set;ZZ)V

    .line 190
    nop

    .line 1849
    move-object v8, v3

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;
    const/4 v10, 0x0

    .line 190
    .local v10, "$i$a$-takeIf-FireRedTrackingView$encounterSurfaceReader$1":I
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getEncounterSurfaceSupported()Z

    move-result v8

    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;
    .end local v10    # "$i$a$-takeIf-FireRedTrackingView$encounterSurfaceReader$1":I
    if-eqz v8, :cond_6

    goto :goto_7

    :cond_6
    move-object v3, v5

    :goto_7
    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    .line 192
    nop

    .line 191
    sget-object v3, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->getGames()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 1850
    .local v8, "$i$f$firstOrNull":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_7
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_8

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/GameProfile;
    const/4 v13, 0x0

    .line 191
    .local v13, "$i$a$-firstOrNull-FireRedTrackingView$caughtReader$1":I
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v14

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    .line 1850
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local v13    # "$i$a$-firstOrNull-FireRedTrackingView$caughtReader$1":I
    if-eqz v12, :cond_7

    goto :goto_8

    .line 1851
    .end local v11    # "element$iv":Ljava/lang/Object;
    :cond_8
    move-object v11, v5

    .line 191
    .end local v3    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$firstOrNull":I
    :goto_8
    check-cast v11, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 192
    if-eqz v11, :cond_9

    .line 191
    nop

    .line 192
    nop

    .line 1849
    move-object v3, v11

    .local v3, "p0":Lcom/chimeragaming/pixelnavigator/GameProfile;
    const/4 v8, 0x0

    .local v8, "$i$f$caughtReader$stub_for_inlining":I
    const/4 v10, 0x0

    .line 192
    .local v10, "$i$a$-let-FireRedTrackingView$caughtReader$2":I
    new-instance v11, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;

    invoke-direct {v11, v3}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;-><init>(Lcom/chimeragaming/pixelnavigator/GameProfile;)V

    .end local v3    # "p0":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local v8    # "$i$f$caughtReader$stub_for_inlining":I
    .end local v10    # "$i$a$-let-FireRedTrackingView$caughtReader$2":I
    goto :goto_9

    :cond_9
    move-object v11, v5

    :goto_9
    iput-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->caughtReader:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;

    .line 195
    nop

    .line 194
    nop

    .line 195
    nop

    .line 193
    sget-object v3, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->getGames()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 1852
    .local v8, "$i$f$firstOrNull":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_a
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_b

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .restart local v11    # "element$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .restart local v12    # "it":Lcom/chimeragaming/pixelnavigator/GameProfile;
    const/4 v13, 0x0

    .line 193
    .local v13, "$i$a$-firstOrNull-FireRedTrackingView$battleDexMetadata$1":I
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v14

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    .line 1852
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local v13    # "$i$a$-firstOrNull-FireRedTrackingView$battleDexMetadata$1":I
    if-eqz v12, :cond_a

    goto :goto_a

    .line 1853
    .end local v11    # "element$iv":Ljava/lang/Object;
    :cond_b
    move-object v11, v5

    .line 193
    .end local v3    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$firstOrNull":I
    :goto_a
    check-cast v11, Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 194
    const-string v3, "pokemon_hlw"

    if-eqz v11, :cond_d

    .line 193
    nop

    .line 194
    nop

    .line 1849
    move-object v8, v11

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/GameProfile;
    const/4 v10, 0x0

    .line 194
    .local v10, "$i$a$-takeIf-FireRedTrackingView$battleDexMetadata$2":I
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :goto_b

    const-string v3, "pokemon_water_blue"

    invoke-static {v12, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local v10    # "$i$a$-takeIf-FireRedTrackingView$battleDexMetadata$2":I
    if-eqz v8, :cond_c

    goto :goto_b

    :cond_c
    move-object v11, v5

    .line 195
    :goto_b
    if-eqz v11, :cond_d

    .line 193
    nop

    .line 195
    nop

    .line 1849
    move-object v8, v11

    .restart local v8    # "it":Lcom/chimeragaming/pixelnavigator/GameProfile;
    const/4 v10, 0x0

    .line 195
    .local v10, "$i$a$-let-FireRedTrackingView$battleDexMetadata$3":I
    new-instance v11, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;

    invoke-direct {v11, v1, v8}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;-><init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;)V

    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local v10    # "$i$a$-let-FireRedTrackingView$battleDexMetadata$3":I
    goto :goto_c

    .line 194
    :cond_d
    move-object v11, v5

    .line 195
    :goto_c
    iput-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleDexMetadata:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;

    .line 197
    nop

    .line 196
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v8, v1, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;-><init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    .line 197
    nop

    .line 1849
    move-object v10, v8

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    const/4 v11, 0x0

    .line 197
    .local v11, "$i$a$-takeIf-FireRedTrackingView$runtimeMapReader$1":I
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .end local v11    # "$i$a$-takeIf-FireRedTrackingView$runtimeMapReader$1":I
    if-eqz v10, :cond_e

    goto :goto_d

    :cond_e
    move-object v8, v5

    :goto_d
    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->runtimeMapReader:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;

    .line 198
    nop

    .line 199
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const/4 v8, 0x1

    if-eqz v3, :cond_f

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    .line 200
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 201
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v9, v4

    .line 206
    nop

    .line 207
    nop

    .line 208
    nop

    .line 209
    nop

    .line 210
    nop

    .line 211
    nop

    .line 212
    nop

    .line 201
    nop

    .line 213
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v19

    .line 201
    nop

    .line 214
    nop

    .line 201
    const v33, 0xffa80

    const/16 v34, 0x0

    const-wide/32 v10, 0x2000550

    const/16 v12, 0x68

    const/4 v13, 0x0

    const/16 v14, 0x22

    const/16 v15, 0x23

    const/16 v16, 0x2c

    const/16 v17, 0x2e

    const/16 v18, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x402

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-direct/range {v9 .. v34}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 199
    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    goto/16 :goto_e

    .line 217
    :cond_f
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    .line 218
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 219
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v9, v4

    .line 226
    nop

    .line 227
    nop

    .line 228
    nop

    .line 229
    nop

    .line 230
    nop

    .line 231
    nop

    .line 232
    nop

    .line 219
    nop

    .line 233
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v19

    .line 219
    nop

    .line 234
    nop

    .line 235
    nop

    .line 219
    const v33, 0xff280

    const/16 v34, 0x0

    const-wide/32 v10, 0x2000420

    const/16 v12, 0x88

    const/4 v13, 0x0

    const/16 v14, 0x22

    const/16 v15, 0x23

    const/16 v16, 0x2c

    const/16 v17, 0x2e

    const/16 v18, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x62c

    const/16 v24, -0x1

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-direct/range {v9 .. v34}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 217
    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    goto/16 :goto_e

    .line 238
    :cond_10
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    .line 239
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 240
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v9, v4

    .line 241
    nop

    .line 242
    nop

    .line 243
    nop

    .line 244
    nop

    .line 245
    nop

    .line 246
    nop

    .line 247
    nop

    .line 248
    const-wide/32 v10, 0x201c33c

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    .line 249
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v19

    .line 240
    nop

    .line 250
    nop

    .line 240
    nop

    .line 251
    const-wide/32 v10, 0x20382a0

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v26

    .line 252
    nop

    .line 240
    nop

    .line 255
    const-wide/16 v10, 0x3179

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v30

    .line 256
    nop

    .line 257
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$battleDexReader$1;

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-direct {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$battleDexReader$1;-><init>(Ljava/lang/Object;)V

    move-object/from16 v32, v7

    check-cast v32, Lkotlin/jvm/functions/Function1;

    .line 240
    const v33, 0x19a00

    const/16 v34, 0x0

    const-wide/32 v10, 0x201c358

    const/16 v12, 0x60

    const/4 v13, 0x0

    const/16 v14, 0x22

    const/16 v15, 0x23

    const/16 v16, 0x2c

    const/16 v17, 0x2e

    const-wide/16 v21, 0x0

    const/16 v23, 0x625

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v27, 0x3

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v31, 0x0

    invoke-direct/range {v9 .. v34}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 238
    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    goto/16 :goto_e

    .line 260
    :cond_11
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v7, "pokemon_heart_and_soul"

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    .line 261
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 262
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v9, v4

    .line 263
    nop

    .line 264
    nop

    .line 265
    nop

    .line 266
    nop

    .line 267
    nop

    .line 268
    nop

    .line 269
    nop

    .line 262
    nop

    .line 270
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v19

    .line 262
    nop

    .line 271
    nop

    .line 262
    const v33, 0xff680

    const/16 v34, 0x0

    const-wide/32 v10, 0x2000420

    const/16 v12, 0x88

    const/4 v13, 0x0

    const/16 v14, 0x22

    const/16 v15, 0x23

    const/16 v16, 0x2c

    const/16 v17, 0x2a

    const/16 v18, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, -0x1

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-direct/range {v9 .. v34}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 260
    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    goto/16 :goto_e

    .line 274
    :cond_12
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v7, "pokemon_glazed"

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const-wide/32 v9, 0x202406c

    if-eqz v3, :cond_13

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    .line 275
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 276
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v11, v4

    .line 277
    nop

    .line 278
    nop

    .line 279
    nop

    .line 280
    nop

    .line 281
    nop

    .line 282
    nop

    .line 283
    nop

    .line 284
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    .line 285
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v21

    .line 276
    const v35, 0xffe00

    const/16 v36, 0x0

    const-wide/32 v12, 0x2024084

    const/16 v14, 0x58

    const/4 v15, 0x0

    const/16 v16, 0x21

    const/16 v17, 0x22

    const/16 v18, 0x2a

    const/16 v19, 0x2c

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    invoke-direct/range {v11 .. v36}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 274
    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    goto/16 :goto_e

    .line 288
    :cond_13
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    .line 289
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 290
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v11, v4

    .line 291
    nop

    .line 292
    nop

    .line 293
    nop

    .line 294
    nop

    .line 295
    nop

    .line 296
    nop

    .line 297
    nop

    .line 298
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    .line 299
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v21

    .line 290
    nop

    .line 300
    nop

    .line 290
    const v35, 0xffa00

    const/16 v36, 0x0

    const-wide/32 v12, 0x2024084

    const/16 v14, 0x58

    const/4 v15, 0x0

    const/16 v16, 0x21

    const/16 v17, 0x22

    const/16 v18, 0x2a

    const/16 v19, 0x2c

    const-wide/16 v23, 0x0

    const/16 v25, 0x4ac

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    invoke-direct/range {v11 .. v36}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 288
    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    goto/16 :goto_e

    .line 303
    :cond_14
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "pokemon_evolved"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const-wide/32 v9, 0x2023bcc

    if-eqz v3, :cond_15

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    .line 304
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 305
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v11, v4

    .line 306
    nop

    .line 307
    nop

    .line 308
    nop

    .line 309
    nop

    .line 310
    nop

    .line 311
    nop

    .line 312
    nop

    .line 313
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    .line 314
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v21

    .line 305
    const v35, 0xffe00

    const/16 v36, 0x0

    const-wide/32 v12, 0x2023be4

    const/16 v14, 0x58

    const/4 v15, 0x0

    const/16 v16, 0x21

    const/16 v17, 0x22

    const/16 v18, 0x2a

    const/16 v19, 0x2c

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    invoke-direct/range {v11 .. v36}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 303
    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    goto/16 :goto_e

    .line 317
    :cond_15
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "pokemon_lazarus"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    .line 318
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 319
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v9, v4

    .line 323
    nop

    .line 324
    nop

    .line 325
    nop

    .line 326
    nop

    .line 327
    nop

    .line 328
    nop

    .line 329
    nop

    .line 319
    nop

    .line 330
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v19

    .line 319
    nop

    .line 331
    nop

    .line 332
    nop

    .line 333
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    .line 319
    const v33, 0xfe280

    const/16 v34, 0x0

    const-wide/32 v10, 0x2000360

    const/16 v12, 0x60

    const/4 v13, 0x0

    const/16 v14, 0x22

    const/16 v15, 0x23

    const/16 v16, 0x2c

    const/16 v17, 0x2e

    const/16 v18, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x618

    const/16 v24, -0x1

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-direct/range {v9 .. v34}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 317
    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    goto/16 :goto_e

    .line 336
    :cond_16
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "mariomon"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_17

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    .line 337
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 338
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v9, v4

    .line 339
    nop

    .line 340
    nop

    .line 341
    nop

    .line 342
    nop

    .line 343
    nop

    .line 344
    nop

    .line 345
    nop

    .line 346
    const-wide/32 v10, 0x2024bd8

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    .line 347
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v19

    .line 338
    nop

    .line 348
    nop

    .line 338
    const v33, 0xffa00

    const/16 v34, 0x0

    const-wide/32 v10, 0x2024bf0

    const/16 v12, 0x60

    const/4 v13, 0x0

    const/16 v14, 0x22

    const/16 v15, 0x23

    const/16 v16, 0x2c

    const/16 v17, 0x2e

    const-wide/16 v21, 0x0

    const/16 v23, 0x800

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-direct/range {v9 .. v34}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 336
    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    goto :goto_e

    .line 351
    :cond_17
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v3

    const-wide/32 v11, 0x3005008

    cmp-long v3, v3, v11

    if-nez v3, :cond_18

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    .line 352
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 353
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v11, v4

    .line 354
    nop

    .line 355
    nop

    .line 356
    nop

    .line 357
    nop

    .line 358
    nop

    .line 359
    nop

    .line 360
    nop

    .line 361
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    .line 362
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v21

    .line 353
    const v35, 0xffe00

    const/16 v36, 0x0

    const-wide/32 v12, 0x2023be4

    const/16 v14, 0x58

    const/4 v15, 0x0

    const/16 v16, 0x21

    const/16 v17, 0x22

    const/16 v18, 0x2a

    const/16 v19, 0x2c

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    invoke-direct/range {v11 .. v36}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 351
    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    goto :goto_e

    .line 365
    :cond_18
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "pokemon_palimpsest"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :palimpsest_battledex_done

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v9, v4

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v19

    const v33, 0xff280

    const/16 v34, 0x0

    const-wide/32 v10, 0x200061c

    const/16 v12, 0x60

    const/4 v13, 0x0

    const/16 v14, 0x22

    const/16 v15, 0x23

    const/16 v16, 0x2c

    const/16 v17, 0x2e

    const/16 v18, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x800

    const/16 v24, -0x1

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-direct/range {v9 .. v34}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    :palimpsest_battledex_done

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "pokemon_dreamstone_mysteries"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :dreamstone_battledex_done

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v9, v4

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v19

    const v33, 0xff280

    const/16 v34, 0x0

    const-wide/32 v10, 0x2000564

    const/16 v12, 0x60

    const/4 v13, 0x0

    const/16 v14, 0x22

    const/16 v15, 0x23

    const/16 v16, 0x2c

    const/16 v17, 0x2e

    const/16 v18, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x800

    const/16 v24, -0x1

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-direct/range {v9 .. v34}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    :dreamstone_battledex_done

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "pokemon_elite_redux"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :elite_redux_battledex_done

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v9, v4

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v19

    const-wide/32 v64, 0x201c480

    invoke-static/range {v64 .. v65}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v26

    const v33, 0xf9280

    const/16 v34, 0x0

    const-wide/32 v10, 0x201c520

    const/16 v12, 0x68

    const/4 v13, 0x0

    const/16 v14, 0x30

    const/16 v15, 0x31

    const/16 v16, 0x37

    const/16 v17, 0x24

    const/16 v18, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x800

    const/16 v24, -0x1

    const/16 v25, 0x0

    const/16 v27, -0x1

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-direct/range {v9 .. v34}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    :elite_redux_battledex_done

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "pokemon_hearth"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :hearth_battledex_done

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v9, v4

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v19

    const v33, 0xff280

    const/16 v34, 0x0

    const-wide/32 v10, 0x2000558

    const/16 v12, 0x68

    const/4 v13, 0x0

    const/16 v14, 0x22

    const/16 v15, 0x23

    const/16 v16, 0x2c

    const/16 v17, 0x2e

    const/16 v18, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x800

    const/16 v24, -0x1

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-direct/range {v9 .. v34}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    :hearth_battledex_done

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "pokemon_water_blue"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :water_blue_battledex_done

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v9, v4

    const-wide/32 v10, 0x20213ec

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v19

    const-wide/32 v10, 0x20213f0

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v26

    const-wide/32 v10, 0x2021410

    const/16 v12, 0x58

    const/4 v13, 0x0

    const/16 v14, 0x21

    const/16 v15, 0x22

    const/16 v16, 0x2a

    const/16 v17, 0x2c

    const-wide/16 v21, 0x0

    const/16 v23, 0x800

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v27, -0x1

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const v33, 0xf9200

    const/16 v34, 0x0

    invoke-direct/range {v9 .. v34}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    :water_blue_battledex_done

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "pokemon_emerald_seaglass"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :seaglass_battledex_done

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v9, v4

    const-wide/32 v10, 0x2000360

    const/16 v12, 0x60

    const/4 v13, 0x0

    const/16 v14, 0x22

    const/16 v15, 0x23

    const/16 v16, 0x2c

    const/16 v17, 0x2a

    const-wide/32 v10, 0x2000344

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v19

    const-wide/16 v21, 0x0

    const/16 v23, 0x800

    const/16 v24, -0x1

    const/16 v25, 0x0

    const-wide/32 v10, 0x2000340

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v26

    const/16 v27, -0x1

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const v33, 0xf9200

    const/16 v34, 0x0

    const-wide/32 v10, 0x2000360

    invoke-direct/range {v9 .. v34}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    :seaglass_battledex_done

    # Earlier game-specific BattleDex branches converge here too. TRE must
    # override their reader before the field assignment below.
    :goto_e
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "pokemon_team_rocket_edition_dragonsden"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :tre_johto_battledex_done

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v9, v4

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v19

    const-wide/32 v10, 0x2024c38

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    const-wide/32 v10, 0x2024c50

    const/16 v12, 0x5c

    const/4 v13, 0x0

    const/16 v14, 0x22

    const/16 v15, 0x23

    const/16 v16, 0x2c

    const/16 v17, 0x2e

    const-wide/16 v21, 0x0

    const/16 v23, 0x800

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    # The count pointer is argument v18 (mask bit 0x80 clear), while v26 is
    # the optional active-state address (default null). TRE uses gMain gate.
    const v33, 0xffa00

    const/16 v34, 0x0

    invoke-direct/range {v9 .. v34}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-direct {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    const-string v7, "pokemon_team_rocket_edition_dragonsden"

    iput-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->gameId:Ljava/lang/String;

    :tre_johto_battledex_done

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythTrackerConfig;->battleReader(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    .line 198
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    .line 367
    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->Companion:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;

    invoke-virtual {v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;->shared(Landroid/content/Context;)Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    .line 368
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    .line 369
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    .line 370
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->scaledDensity:F

    .line 368
    invoke-direct {v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;-><init>(FF)V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-static {v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->attach(Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;Landroid/view/View;)V

    .line 372
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/chimeragaming/pixelnavigator/R$drawable;->hidden_item_icon:I

    invoke-static {v3, v4}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->hiddenItemIcon:Landroid/graphics/Bitmap;

    .line 373
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 374
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->locationWorker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 375
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->renderLock:Ljava/lang/Object;

    .line 376
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    .line 385
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapObjects:Ljava/util/List;

    .line 387
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;

    .line 388
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastKnownObjectPositions:Ljava/util/Map;

    .line 390
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->party:Ljava/util/List;

    .line 391
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getBadgeRequirements()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_19

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    goto :goto_f

    :cond_19
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getBadgeFlags()[I

    move-result-object v3

    array-length v3, v3

    :goto_f
    new-array v3, v3, [Z

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->badges:[Z

    .line 392
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapItems:Ljava/util/List;

    .line 393
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 394
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->encounters:Ljava/util/List;

    .line 397
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    .line 399
    const-string v3, "Waiting for RetroArch Network Commands on port 55355"

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->message:Ljava/lang/String;

    .line 408
    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapZoom:F

    .line 417
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pendingBattleOpponents:Ljava/util/List;

    .line 422
    new-instance v3, Landroid/view/ScaleGestureDetector;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$scaleDetector$1;

    invoke-direct {v4, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$scaleDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)V

    check-cast v4, Landroid/view/ScaleGestureDetector$OnScaleGestureListener;

    invoke-direct {v3, v1, v4}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    .line 435
    new-instance v3, Landroid/view/GestureDetector;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$gestureDetector$1;

    invoke-direct {v4, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$gestureDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)V

    check-cast v4, Landroid/view/GestureDetector$OnGestureListener;

    invoke-direct {v3, v1, v4}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->gestureDetector:Landroid/view/GestureDetector;

    .line 445
    nop

    .line 446
    const/16 v3, 0xe

    const/16 v4, 0x16

    invoke-static {v6, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->setBackgroundColor(I)V

    .line 447
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->locationWorker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda10;

    invoke-direct {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda10;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)V

    const-wide/16 v8, 0x14

    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isEclat:Z
    if-eqz v3, :eclat_location_interval_ready
    const-wide/16 v8, 0xa
    :eclat_location_interval_ready

    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isTreJohto:Z
    if-eqz v3, :tre_location_interval_ready
    const-wide/16 v8, 0x8
    :tre_location_interval_ready
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->isGame(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :monomyth_location_interval_ready
    const-wide/16 v8, 0x1
    :monomyth_location_interval_ready

    sget-object v10, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0x0

    invoke-interface/range {v4 .. v10}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 448
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda12;

    invoke-direct {v12, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda12;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)V

    const-wide/16 v15, 0x14

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "pokemon_eclat_pourpre"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :eclat_detail_interval_ready

    const-wide/16 v15, 0x20

    :eclat_detail_interval_ready
    sget-object v17, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v13, 0x0

    invoke-interface/range {v11 .. v17}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 449
    nop

    .line 63
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static final synthetic access$getBATTLE_STATE_AUTHORITATIVE_GAMES$cp()Ljava/util/Set;
    .locals 1

    .line 63
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->BATTLE_STATE_AUTHORITATIVE_GAMES:Ljava/util/Set;

    return-object v0
.end method

.method public static final synthetic access$getBattleOpponents$p(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)Ljava/util/List;
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    .line 63
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    return-object v0
.end method

.method public static final synthetic access$getLAZARUS_FROAKIE_NAME$cp()[B
    .locals 1

    .line 63
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->LAZARUS_FROAKIE_NAME:[B

    return-object v0
.end method

.method public static final synthetic access$getLAZARUS_SUBSTRUCTURE_ORDERS$cp()[[I
    .locals 1

    .line 63
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->LAZARUS_SUBSTRUCTURE_ORDERS:[[I

    return-object v0
.end method

.method public static final synthetic access$getLocation$p(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    .line 63
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    return-object v0
.end method

.method public static final synthetic access$getMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    .line 63
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapZoom:F

    return v0
.end method

.method public static final synthetic access$minimumMapZoom(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    .line 63
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->minimumMapZoom()F

    move-result v0

    return v0
.end method

.method public static final synthetic access$resetMapViewport(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    .line 63
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->resetMapViewport()V

    return-void
.end method

.method public static final synthetic access$setMapPanX$p(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .param p1, "<set-?>"    # F

    .line 63
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPanX:F

    return-void
.end method

.method public static final synthetic access$setMapPanY$p(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .param p1, "<set-?>"    # F

    .line 63
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPanY:F

    return-void
.end method

.method public static final synthetic access$setMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .param p1, "<set-?>"    # F

    .line 63
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapZoom:F

    return-void
.end method

.method private final authoredFacingDirection(I)Ljava/lang/Integer;
    .locals 10
    .param p1, "movementType"    # I

    .line 1368
    nop

    .line 1370
    const/4 v0, 0x3

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz p1, :cond_0

    if-ge p1, v0, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    if-nez v3, :cond_d

    .line 1371
    const/4 v3, 0x4

    if-eq p1, v3, :cond_d

    .line 1372
    const/16 v4, 0x8

    if-eq p1, v4, :cond_d

    .line 1373
    const/16 v4, 0xb

    const/16 v5, 0xe

    if-gt v4, p1, :cond_1

    if-ge p1, v5, :cond_1

    move v4, v1

    goto :goto_1

    :cond_1
    move v4, v2

    :goto_1
    if-nez v4, :cond_d

    .line 1374
    const/16 v4, 0x15

    const/16 v6, 0x11

    if-gt v6, p1, :cond_2

    if-ge p1, v4, :cond_2

    move v7, v1

    goto :goto_2

    :cond_2
    move v7, v2

    :goto_2
    if-nez v7, :cond_d

    .line 1375
    const/16 v7, 0x16

    if-eq p1, v7, :cond_d

    .line 1376
    const/16 v7, 0x17

    const/16 v8, 0x19

    if-gt v7, p1, :cond_3

    if-ge p1, v8, :cond_3

    move v7, v1

    goto :goto_3

    :cond_3
    move v7, v2

    :goto_3
    if-nez v7, :cond_d

    .line 1377
    const/16 v7, 0x1a

    if-eq p1, v7, :cond_d

    .line 1378
    const/16 v7, 0x1f

    if-eq p1, v7, :cond_d

    .line 1379
    const/16 v7, 0x23

    if-eq p1, v7, :cond_d

    .line 1380
    const/16 v7, 0x28

    if-eq p1, v7, :cond_d

    .line 1381
    const/16 v7, 0x2c

    if-eq p1, v7, :cond_d

    .line 1382
    const/16 v7, 0x2e

    if-eq p1, v7, :cond_d

    .line 1383
    const/16 v7, 0x32

    if-eq p1, v7, :cond_d

    .line 1384
    const/16 v7, 0x36

    if-eq p1, v7, :cond_d

    .line 1385
    const/16 v7, 0x39

    const/16 v9, 0x3b

    if-gt v7, p1, :cond_4

    if-ge p1, v9, :cond_4

    move v7, v1

    goto :goto_4

    :cond_4
    move v7, v2

    :goto_4
    if-nez v7, :cond_d

    .line 1386
    const/16 v7, 0x3c

    if-eq p1, v7, :cond_d

    .line 1387
    const/16 v7, 0x3f

    if-eq p1, v7, :cond_d

    .line 1388
    const/16 v7, 0x40

    if-eq p1, v7, :cond_d

    .line 1389
    const/16 v7, 0x44

    if-eq p1, v7, :cond_d

    .line 1390
    const/16 v7, 0x48

    if-eq p1, v7, :cond_d

    .line 1391
    const/16 v7, 0x4d

    if-ne p1, v7, :cond_5

    goto/16 :goto_9

    .line 1394
    :cond_5
    if-eq p1, v0, :cond_c

    .line 1395
    const/4 v7, 0x7

    if-eq p1, v7, :cond_c

    .line 1396
    const/16 v7, 0xf

    if-gt v7, p1, :cond_6

    if-ge p1, v6, :cond_6

    goto :goto_5

    :cond_6
    move v1, v2

    :goto_5
    if-nez v1, :cond_c

    .line 1397
    if-eq p1, v4, :cond_c

    .line 1398
    if-eq p1, v8, :cond_c

    .line 1399
    const/16 v1, 0x1d

    if-eq p1, v1, :cond_c

    .line 1400
    const/16 v1, 0x21

    if-eq p1, v1, :cond_c

    .line 1401
    const/16 v1, 0x26

    if-eq p1, v1, :cond_c

    .line 1402
    const/16 v1, 0x2a

    if-eq p1, v1, :cond_c

    .line 1403
    const/16 v1, 0x2d

    if-eq p1, v1, :cond_c

    .line 1404
    const/16 v1, 0x31

    if-eq p1, v1, :cond_c

    .line 1405
    const/16 v1, 0x35

    if-eq p1, v1, :cond_c

    .line 1406
    if-eq p1, v9, :cond_c

    .line 1407
    const/16 v1, 0x41

    if-eq p1, v1, :cond_c

    .line 1408
    const/16 v1, 0x45

    if-eq p1, v1, :cond_c

    .line 1409
    const/16 v1, 0x49

    if-eq p1, v1, :cond_c

    .line 1410
    const/16 v1, 0x4e

    if-ne p1, v1, :cond_7

    goto/16 :goto_8

    .line 1413
    :cond_7
    const/4 v1, 0x5

    if-eq p1, v1, :cond_b

    .line 1414
    const/16 v1, 0x9

    if-eq p1, v1, :cond_b

    .line 1415
    if-eq p1, v5, :cond_b

    .line 1416
    const/16 v1, 0x1b

    if-eq p1, v1, :cond_b

    .line 1417
    const/16 v1, 0x20

    if-eq p1, v1, :cond_b

    .line 1418
    const/16 v1, 0x22

    if-eq p1, v1, :cond_b

    .line 1419
    const/16 v1, 0x25

    if-eq p1, v1, :cond_b

    .line 1420
    const/16 v1, 0x2b

    if-eq p1, v1, :cond_b

    .line 1421
    const/16 v1, 0x2f

    if-eq p1, v1, :cond_b

    .line 1422
    const/16 v1, 0x33

    if-eq p1, v1, :cond_b

    .line 1423
    const/16 v1, 0x37

    if-eq p1, v1, :cond_b

    .line 1424
    const/16 v1, 0x3d

    if-eq p1, v1, :cond_b

    .line 1425
    const/16 v1, 0x42

    if-eq p1, v1, :cond_b

    .line 1426
    const/16 v1, 0x46

    if-eq p1, v1, :cond_b

    .line 1427
    const/16 v1, 0x4a

    if-eq p1, v1, :cond_b

    .line 1428
    const/16 v1, 0x4f

    if-ne p1, v1, :cond_8

    goto :goto_7

    .line 1431
    :cond_8
    const/4 v0, 0x6

    if-eq p1, v0, :cond_a

    .line 1432
    const/16 v0, 0xa

    if-eq p1, v0, :cond_a

    .line 1433
    const/16 v0, 0x1c

    if-eq p1, v0, :cond_a

    .line 1434
    const/16 v0, 0x1e

    if-eq p1, v0, :cond_a

    .line 1435
    const/16 v0, 0x24

    if-eq p1, v0, :cond_a

    .line 1436
    const/16 v0, 0x27

    if-eq p1, v0, :cond_a

    .line 1437
    const/16 v0, 0x29

    if-eq p1, v0, :cond_a

    .line 1438
    const/16 v0, 0x30

    if-eq p1, v0, :cond_a

    .line 1439
    const/16 v0, 0x34

    if-eq p1, v0, :cond_a

    .line 1440
    const/16 v0, 0x38

    if-eq p1, v0, :cond_a

    .line 1441
    const/16 v0, 0x3e

    if-eq p1, v0, :cond_a

    .line 1442
    const/16 v0, 0x43

    if-eq p1, v0, :cond_a

    .line 1443
    const/16 v0, 0x47

    if-eq p1, v0, :cond_a

    .line 1444
    const/16 v0, 0x4b

    if-eq p1, v0, :cond_a

    .line 1445
    const/16 v0, 0x50

    if-ne p1, v0, :cond_9

    goto :goto_6

    .line 1448
    :cond_9
    const/4 v0, 0x0

    goto :goto_a

    .line 1445
    :cond_a
    :goto_6
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_a

    .line 1428
    :cond_b
    :goto_7
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_a

    .line 1410
    :cond_c
    :goto_8
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_a

    .line 1391
    :cond_d
    :goto_9
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1449
    :goto_a
    return-object v0
.end method

.method private final battleEntries()Ljava/util/List;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;",
            ">;"
        }
    .end annotation

    .line 1770
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 1947
    .local v2, "$i$f$map":I
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1948
    .local v5, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 1949
    .local v7, "item$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;

    .local v8, "opponent":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;
    const/4 v9, 0x0

    .line 1771
    .local v9, "$i$a$-map-FireRedTrackingView$battleEntries$1":I
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getSpecies()I

    move-result v11

    invoke-virtual {v10, v11}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;

    move-result-object v10

    .line 1776
    .local v10, "species":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleDexMetadata:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;

    if-eqz v11, :cond_0

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getSpecies()I

    move-result v13

    invoke-virtual {v11, v13}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;->entryForSpeciesId(I)Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;

    move-result-object v11

    goto :goto_1

    :cond_0
    const/4 v11, 0x0

    .line 1777
    .local v11, "metadata":Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;
    :goto_1
    if-eqz v11, :cond_1

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;->getType1()Ljava/lang/Integer;

    move-result-object v13

    if-eqz v13, :cond_1

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    goto :goto_2

    :cond_1
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getType1()I

    move-result v13

    :goto_2
    move/from16 v17, v13

    .line 1778
    .local v17, "type1":I
    if-eqz v11, :cond_2

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;->getType2()Ljava/lang/Integer;

    move-result-object v13

    if-eqz v13, :cond_2

    :goto_3
    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    :goto_4
    move/from16 v18, v13

    goto :goto_6

    :cond_2
    if-eqz v11, :cond_3

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;->getType1()Ljava/lang/Integer;

    move-result-object v13

    goto :goto_5

    :cond_3
    const/4 v13, 0x0

    :goto_5
    if-eqz v13, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getType2()I

    move-result v13

    goto :goto_4

    .line 1779
    .local v18, "type2":I
    :goto_6
    new-instance v13, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;

    .line 1780
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getSpecies()I

    move-result v15

    # The battle panel displays this number; artwork and caught-state lookups
    # below still use the ROM's internal species ID.
    iget-boolean v14, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isEclat:Z
    if-nez v14, :eclat_battle_number_lookup
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v14
    const-string v12, "pokemon_team_rocket_edition_dragonsden"
    invoke-static {v14, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v14
    if-eqz v14, :eclat_battle_number_ready
    :eclat_battle_number_lookup
    if-eqz v10, :eclat_battle_number_ready
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;->getNationalDex()I
    move-result v14
    if-lez v14, :eclat_battle_number_ready
    move v15, v14
    :eclat_battle_number_ready

    .line 1781
    if-eqz v11, :cond_6

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;->getName()Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_5

    goto :goto_8

    :cond_5
    :goto_7
    move-object/from16 v16, v14

    goto :goto_9

    :cond_6
    :goto_8
    if-eqz v10, :cond_7

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;->getName()Ljava/lang/String;

    move-result-object v14

    goto :goto_7

    :cond_7
    const-string v14, "Unknown"

    goto :goto_7

    .line 1782
    :goto_9
    nop

    .line 1783
    nop

    .line 1784
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getLevel()I

    move-result v19

    .line 1785
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getSpecies()I

    move-result v14

    invoke-direct {v0, v14, v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isCaught(ILcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;)Z

    move-result v14

    const/4 v12, 0x0

    if-nez v14, :cond_9

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getCaught()Z

    move-result v14

    if-eqz v14, :cond_8

    goto :goto_a

    :cond_8
    move/from16 v21, v12

    goto :goto_b

    :cond_9
    :goto_a
    const/4 v14, 0x1

    move/from16 v21, v14

    .line 1786
    :goto_b
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getSpecies()I

    move-result v0

    move-object/from16 v22, v1

    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .local v22, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x2

    move/from16 v23, v2

    const/4 v2, 0x0

    .end local v2    # "$i$f$map":I
    .local v23, "$i$f$map":I
    invoke-static {v14, v0, v12, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->sprite$default(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;IZILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object/from16 v14, p0
    invoke-static {v14, v8, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->opponent(Ljava/lang/Object;Ljava/lang/Object;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v0

    .line 1779
    move-object v14, v13

    move/from16 v20, v21

    move-object/from16 v21, v0

    invoke-direct/range {v14 .. v21}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;-><init>(ILjava/lang/String;IIIZLandroid/graphics/Bitmap;)V

    .line 1787
    nop

    .line 1949
    .end local v8    # "opponent":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;
    .end local v9    # "$i$a$-map-FireRedTrackingView$battleEntries$1":I
    .end local v10    # "species":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;
    .end local v11    # "metadata":Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;
    .end local v17    # "type1":I
    .end local v18    # "type2":I
    invoke-interface {v3, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    move/from16 v2, v23

    goto/16 :goto_0

    .line 1950
    .end local v7    # "item$iv$iv":Ljava/lang/Object;
    .end local v22    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$map":I
    .restart local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v2    # "$i$f$map":I
    :cond_a
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    move-object v0, v3

    check-cast v0, Ljava/util/List;

    .line 1947
    nop

    .line 1788
    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$map":I
    return-object v0
.end method

.method private final currentUnclaimedMapItems()Ljava/util/List;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;",
            ">;"
        }
    .end annotation

    .line 1723
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getVisiblePickupEventsOnly()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1724
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda0;-><init>()V

    .line 1725
    invoke-static {v1, v2}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda11;

    invoke-direct {v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda11;-><init>()V

    .line 1726
    invoke-static {v1, v2}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 1727
    invoke-static {v1}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v1

    goto :goto_0

    .line 1728
    :cond_0
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v1

    .line 1723
    :goto_0
    nop

    .line 1729
    .local v1, "livePickupTiles":Ljava/util/Set;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .line 1730
    nop

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 1934
    .local v3, "$i$f$filter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1935
    .local v6, "$i$f$filterTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_1
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const-string v9, "pickup"

    if-eqz v8, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v8

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    .local v12, "item":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    const/4 v13, 0x0

    .line 1731
    .local v13, "$i$a$-filter-FireRedTrackingView$currentUnclaimedMapItems$candidates$1":I
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getVisiblePickupEventsOnly()Z

    move-result v14

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v10
    const-string v11, "pokemon_lazarus"
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-nez v10, :cond_3

    if-eqz v14, :cond_3

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getKind()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 1732
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getX()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getY()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v9, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    invoke-interface {v1, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    goto :goto_2

    :cond_2
    const/4 v10, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v10, 0x1

    .line 1935
    .end local v12    # "item":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    .end local v13    # "$i$a$-filter-FireRedTrackingView$currentUnclaimedMapItems$candidates$1":I
    :goto_3
    if-eqz v10, :cond_1

    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1936
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterTo":I
    check-cast v4, Ljava/util/List;

    .line 1934
    nop

    .line 1730
    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    nop

    .line 1729
    move-object v2, v4

    .line 1734
    .local v2, "candidates":Ljava/util/List;
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->flags:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;

    if-nez v3, :cond_5

    return-object v2

    .line 1735
    .local v3, "snapshot":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;
    :cond_5
    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1937
    .local v5, "$i$f$filterNot":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 1938
    .local v8, "$i$f$filterNotTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_6
    :goto_4
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_12

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    .local v14, "item":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    const/4 v15, 0x0

    .line 1736
    .local v15, "$i$a$-filterNot-FireRedTrackingView$currentUnclaimedMapItems$1":I
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getKind()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v16

    const/16 v17, 0x0

    sparse-switch v16, :sswitch_data_0

    :cond_7
    :goto_5
    goto/16 :goto_b

    :sswitch_0
    const-string v11, "painted"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_8

    goto :goto_5

    :sswitch_1
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_7

    .line 1737
    :cond_8
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getFlag()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .line 1849
    .local v11, "it":I
    const/16 v18, 0x0

    .line 1737
    .local v18, "$i$a$-takeIf-FireRedTrackingView$currentUnclaimedMapItems$1$flag$1":I
    if-ltz v11, :cond_9

    const/4 v11, 0x1

    goto :goto_6

    :cond_9
    const/4 v11, 0x0

    .end local v11    # "it":I
    .end local v18    # "$i$a$-takeIf-FireRedTrackingView$currentUnclaimedMapItems$1$flag$1":I
    :goto_6
    if-eqz v11, :cond_10

    move-object/from16 v17, v10

    goto :goto_c

    .line 1736
    :sswitch_2
    const-string v11, "hidden"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_a

    goto :goto_5

    .line 1738
    :cond_a
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getFlag()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .line 1849
    .restart local v11    # "it":I
    const/16 v18, 0x0

    .line 1738
    .local v18, "$i$a$-takeIf-FireRedTrackingView$currentUnclaimedMapItems$1$flag$2":I
    if-ltz v11, :cond_b

    const/4 v11, 0x1

    goto :goto_7

    :cond_b
    const/4 v11, 0x0

    .end local v11    # "it":I
    .end local v18    # "$i$a$-takeIf-FireRedTrackingView$currentUnclaimedMapItems$1$flag$2":I
    :goto_7
    if-eqz v11, :cond_c

    goto :goto_8

    :cond_c
    move-object/from16 v10, v17

    :goto_8
    if-nez v10, :cond_f

    .line 1739
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getHiddenId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .line 1849
    .restart local v11    # "it":I
    const/16 v18, 0x0

    .line 1739
    .local v18, "$i$a$-takeIf-FireRedTrackingView$currentUnclaimedMapItems$1$flag$3":I
    if-ltz v11, :cond_d

    const/4 v11, 0x1

    goto :goto_9

    :cond_d
    const/4 v11, 0x0

    .end local v11    # "it":I
    .end local v18    # "$i$a$-takeIf-FireRedTrackingView$currentUnclaimedMapItems$1$flag$3":I
    :goto_9
    if-eqz v11, :cond_e

    goto :goto_a

    :cond_e
    move-object/from16 v10, v17

    :goto_a
    if-eqz v10, :cond_10

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getHiddenItemFlagStart()I

    move-result v11

    add-int/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    goto :goto_c

    .line 1738
    :cond_f
    move-object/from16 v17, v10

    goto :goto_c

    .line 1740
    :goto_b
    nop

    .line 1736
    :cond_10
    :goto_c
    move-object/from16 v10, v17

    .line 1742
    .local v10, "flag":Ljava/lang/Integer;
    if-eqz v10, :cond_11

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-virtual {v3, v11}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;->isSet(I)Z

    move-result v11

    if-eqz v11, :cond_11

    const/4 v10, 0x1

    goto :goto_d

    :cond_11
    const/4 v10, 0x0

    .line 1938
    .end local v10    # "flag":Ljava/lang/Integer;
    .end local v14    # "item":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    .end local v15    # "$i$a$-filterNot-FireRedTrackingView$currentUnclaimedMapItems$1":I
    :goto_d
    if-nez v10, :cond_6

    invoke-interface {v6, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_4

    .line 1939
    .end local v13    # "element$iv$iv":Ljava/lang/Object;
    :cond_12
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$filterNotTo":I
    check-cast v6, Ljava/util/List;

    .line 1937
    nop

    .line 1735
    .end local v4    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterNot":I
    return-object v6

    :sswitch_data_0
    .sparse-switch
        -0x48916256 -> :sswitch_2
        -0x3aeaf584 -> :sswitch_1
        -0x2fc49a83 -> :sswitch_0
    .end sparse-switch
.end method

.method private static final currentUnclaimedMapItems$lambda$124(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1725
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getCategory()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->PICKUP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final currentUnclaimedMapItems$lambda$125(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Lkotlin/Pair;
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1726
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method

.method private final updateEclatMotion(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Z
    .locals 7
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isEclat:Z
    if-eqz v0, :eclat_motion_none
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v0
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v1
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I
    move-result v2
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I
    move-result v3
    int-to-float v4, v2
    int-to-float v5, v3
    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatMotionX:F
    iput v5, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatMotionY:F
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatNativeMotion:Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;
    if-eqz v6, :eclat_motion_return
    invoke-virtual {v6, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->getPosition(II)Landroid/graphics/PointF;
    move-result-object v6
    if-eqz v6, :eclat_motion_return
    iget v4, v6, Landroid/graphics/PointF;->x:F
    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatMotionX:F
    iget v5, v6, Landroid/graphics/PointF;->y:F
    iput v5, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatMotionY:F
    :eclat_motion_return
    const/4 v0, 0x0
    return v0
    :eclat_motion_none
    const/4 v0, 0x0
    return v0
.end method

.method private final eclatOamSpritePosition(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Landroid/graphics/PointF;
    .locals 14

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatOamSample:Lcom/chimeragaming/pixelnavigator/ui/EclatOamSample;
    if-eqz v4, :eclat_oam_unavailable
    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/ui/EclatOamSample;->oam:[B
    if-eqz v5, :eclat_oam_unavailable

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveOamSlot()I
    move-result v6

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object v0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I
    move-result v7
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I
    move-result v8

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1

    :eclat_oam_find_player
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-nez v2, :eclat_oam_player_item
    goto :eclat_oam_unavailable
    :eclat_oam_player_item
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z
    move-result v3
    if-eqz v3, :eclat_oam_find_player
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveOamSlot()I
    move-result v9
    if-gez v9, :eclat_oam_player_slot_ready
    goto :eclat_oam_unavailable
    :eclat_oam_player_slot_ready
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object v2
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I
    move-result v10
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I
    move-result v11
    iget v12, v4, Lcom/chimeragaming/pixelnavigator/ui/EclatOamSample;->playerX:F
    iget v13, v4, Lcom/chimeragaming/pixelnavigator/ui/EclatOamSample;->playerY:F
    const/4 v0, 0x5
    new-array v4, v0, [I
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I
    move-result v0
    const/4 v1, 0x0
    aput v0, v4, v1
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I
    move-result v0
    const/4 v1, 0x1
    aput v0, v4, v1
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I
    move-result v0
    const/4 v1, 0x2
    aput v0, v4, v1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    if-eqz v0, :eclat_oam_unavailable
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v1
    shl-int/lit8 v1, v1, 0x8
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v0
    or-int/2addr v1, v0
    const/4 v0, 0x3
    aput v1, v4, v0
    invoke-static/range {v4 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/EclatOam;->liveWorldPosition([I[BIIIIIIFF)Landroid/graphics/PointF;
    move-result-object v0
    const/4 v1, 0x4
    aget v1, v4, v1
    if-ltz v1, :eclat_oam_position_done
    invoke-virtual {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->setLiveOamSlot(I)V
    :eclat_oam_position_done
    return-object v0

    :eclat_oam_unavailable
    const/4 v0, 0x0
    return-object v0
.end method

.method private final eclatSpritePosition(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Landroid/graphics/PointF;
    .locals 3
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isTreJohto:Z
    if-eqz v0, :eclat_sprite_motion
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treNativeMotion:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;
    if-eqz v0, :eclat_oam_fallback
    invoke-virtual {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcPosition(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Landroid/graphics/PointF;
    move-result-object v0
    if-eqz v0, :eclat_oam_fallback
    return-object v0

    :eclat_sprite_motion
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatOamSpritePosition(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Landroid/graphics/PointF;
    move-result-object v0
    if-eqz v0, :eclat_oam_fallback
    return-object v0
    :eclat_oam_fallback
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I
    move-result v2
    int-to-float v2, v2
    new-instance v0, Landroid/graphics/PointF;
    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V
    return-object v0
.end method

.method private final eclatDisplayX(ILcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)F
    .locals 2

    const/4 v0, 0x0
    invoke-static {p0, v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->position(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/graphics/PointF;
    move-result-object v0
    if-eqz v0, :monomyth_legacy_display
    iget v0, v0, Landroid/graphics/PointF;->x:F
    return v0
    :monomyth_legacy_display

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isTreJohto:Z
    if-eqz v0, :tre_x_unavailable
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionReady:Z
    if-eqz v0, :tre_x_unavailable
    if-eqz p2, :tre_x_unavailable
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionGroup:I
    if-ne v0, v1, :tre_x_unavailable
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionNumber:I
    if-ne v0, v1, :tre_x_unavailable
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionX:F
    return v0
    :tre_x_unavailable
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isEclat:Z
    if-eqz v0, :eclat_x_raw
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatMotionX:F
    return v0
    :eclat_x_raw
    int-to-float v0, p1
    return v0
.end method

.method private final updateTreNativeMotion(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V
    .locals 6

    if-eqz p1, :tre_native_done
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v3
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v4
    iget-boolean v5, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionReady:Z
    if-eqz v5, :tre_native_same_map
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionGroup:I
    if-ne v5, v3, :tre_native_new_map
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionNumber:I
    if-eq v5, v4, :tre_native_same_map
    :tre_native_new_map
    const/4 v5, 0x0
    iput-boolean v5, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionReady:Z
    :tre_native_same_map
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treNativeMotion:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;
    if-nez v0, :tre_native_created
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;
    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;-><init>()V
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treNativeMotion:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;
    invoke-virtual {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->setInvalidationView(Landroid/view/View;)V
    :tre_native_created
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->locationClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->refreshSaveIdentity(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;II)V
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;
    invoke-virtual {v0, v1, p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->update(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/util/List;)Landroid/graphics/PointF;
    move-result-object v0
    if-eqz v0, :tre_native_done
    iget v1, v0, Landroid/graphics/PointF;->x:F
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionX:F
    iget v1, v0, Landroid/graphics/PointF;->y:F
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionY:F
    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionGroup:I
    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionNumber:I
    const/4 v1, 0x1
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionReady:Z
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v1
    iput-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treLastMotionInvalidateAt:J
    :tre_native_done
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->postInvalidate()V
    return-void
.end method

.method private final eclatDisplayY(ILcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)F
    .locals 2

    const/4 v0, 0x0
    invoke-static {p0, v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->position(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/graphics/PointF;
    move-result-object v0
    if-eqz v0, :monomyth_legacy_display
    iget v0, v0, Landroid/graphics/PointF;->y:F
    return v0
    :monomyth_legacy_display

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isTreJohto:Z
    if-eqz v0, :tre_y_unavailable
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionReady:Z
    if-eqz v0, :tre_y_unavailable
    if-eqz p2, :tre_y_unavailable
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionGroup:I
    if-ne v0, v1, :tre_y_unavailable
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionNumber:I
    if-ne v0, v1, :tre_y_unavailable
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treMotionY:F
    return v0
    :tre_y_unavailable
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isEclat:Z
    if-eqz v0, :eclat_y_raw
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatMotionY:F
    return v0
    :eclat_y_raw
    int-to-float v0, p1
    return v0
.end method

.method private final defaultMapZoom()F
    .locals 1

    .line 1668
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method private final dp(F)F
    .locals 1
    .param p1, "value"    # F

    .line 1807
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    return v0
.end method

.method private final drawCentered(Landroid/graphics/Canvas;Ljava/lang/String;)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "value"    # Ljava/lang/String;

    .line 1615
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0x333334

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1616
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1617
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1618
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1619
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1620
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1621
    return-void
.end method

.method private final drawEncounterPanel(Landroid/graphics/Canvas;)V
    .locals 25
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 1584
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_wild_encounters"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1585
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 1586
    return-void

    .line 1588
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    if-nez v1, :cond_1

    move-object v1, v0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    .local v1, "$this$drawEncounterPanel_u24lambda_u24114":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    const/4 v2, 0x0

    .line 1589
    .local v2, "$i$a$-run-FireRedTrackingView$drawEncounterPanel$surface$1":I
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 1590
    return-void

    .end local v1    # "$this$drawEncounterPanel_u24lambda_u24114":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .end local v2    # "$i$a$-run-FireRedTrackingView$drawEncounterPanel$surface$1":I
    :cond_1
    nop

    .line 1592
    .local v1, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->getLabel()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->encounters:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v8, 0x0

    const/4 v9, 0x0

    :rate_sum_loop
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :rate_sum_done

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->getChance()I

    move-result v7

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->getMinChance()I

    move-result v6

    if-ltz v6, :rate_variation_done

    if-eq v6, v7, :rate_variation_done

    const/4 v9, 0x1

    :rate_variation_done

    add-int/2addr v8, v7

    goto :rate_sum_loop

    :rate_sum_done

    if-eqz v9, :rate_sum_checked

    const/16 v6, 0x64

    if-gt v8, v6, :rate_sum_checked

    const/16 v8, 0x65

    :rate_sum_checked
    move/from16 v24, v8

    const/16 v6, 0x64

    if-le v8, v6, :rate_subtitle_done

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " - rates vary"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :rate_subtitle_done

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->encounters:Ljava/util/List;

    check-cast v5, Ljava/lang/Iterable;

    const/16 v6, 0x8

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v6

    const-string v7, "pokemon_elite_redux"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :elite_encounter_row_limit_default

    const/16 v6, 0xc

    goto :elite_encounter_row_limit_ready

    :elite_encounter_row_limit_default

    const/16 v6, 0x8

    :elite_encounter_row_limit_ready

    invoke-static {v5, v6}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1918
    .local v6, "$i$f$map":I
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v5

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 1919
    .local v9, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 1920
    .local v11, "item$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;

    .local v12, "encounter":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;
    const/4 v13, 0x0

    .line 1593
    .local v13, "$i$a$-map-FireRedTrackingView$drawEncounterPanel$1":I
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->getSpecies()I

    move-result v15

    invoke-virtual {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;

    move-result-object v14

    .line 1594
    .local v14, "species":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;
    new-instance v15, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;

    .line 1595
    if-eqz v14, :cond_3

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;->getName()Ljava/lang/String;

    move-result-object v16

    if-nez v16, :cond_2

    goto :goto_1

    :cond_2
    move-object/from16 v17, v5

    move/from16 v18, v6

    move-object/from16 v23, v16

    move-object/from16 v16, v1

    move-object/from16 v1, v23

    goto :goto_2

    :cond_3
    :goto_1
    move-object/from16 v16, v1

    .end local v1    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .local v16, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->getSpecies()I

    move-result v1

    move-object/from16 v17, v5

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .local v17, "$this$map$iv":Ljava/lang/Iterable;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v18, v6

    .end local v6    # "$i$f$map":I
    .local v18, "$i$f$map":I
    const-string v6, "Species "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1596
    :goto_2
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->getMinLevel()I

    move-result v5

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->getMaxLevel()I

    move-result v6

    move-object/from16 v19, v8

    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v19, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->getChance()I

    move-result v8

    move/from16 v20, v9

    .end local v9    # "$i$f$mapTo":I
    .local v20, "$i$f$mapTo":I
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v21, v10

    const-string v10, "Lv "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, "-"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    move/from16 v13, v24

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->getMinChance()I

    move-result v6

    const/16 v9, 0x64

    if-le v13, v9, :rate_show

    if-ltz v6, :rate_label_done

    :rate_show

    const-string v9, " \u00b7 "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-ltz v6, :rate_single

    if-eq v6, v8, :rate_single

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    :rate_single

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "%"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    :rate_label_done

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1597
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->getSpecies()I

    move-result v8

    const/4 v9, 0x2

    const/4 v10, 0x0

    move-object/from16 v22, v11

    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    .local v22, "item$iv$iv":Ljava/lang/Object;
    const/4 v11, 0x0

    invoke-static {v6, v8, v11, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->sprite$default(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;IZILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 1598
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->getSpecies()I

    move-result v8

    invoke-direct {v0, v8, v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isCaught(ILcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;)Z

    move-result v8

    .line 1594
    invoke-direct {v15, v1, v5, v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Z)V

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->getSpecies()I

    move-result v8

    invoke-static {v15, v8}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pokemon(Ljava/lang/Object;I)V

    .line 1599
    nop

    .line 1920
    .end local v12    # "encounter":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;
    .end local v13    # "$i$a$-map-FireRedTrackingView$drawEncounterPanel$1":I
    .end local v14    # "species":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;
    invoke-interface {v7, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v16

    move-object/from16 v5, v17

    move/from16 v6, v18

    move-object/from16 v8, v19

    move/from16 v9, v20

    move-object/from16 v10, v21

    goto/16 :goto_0

    .line 1921
    .end local v16    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .end local v17    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v18    # "$i$f$map":I
    .end local v19    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v20    # "$i$f$mapTo":I
    .end local v22    # "item$iv$iv":Ljava/lang/Object;
    .restart local v1    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .restart local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$map":I
    .restart local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v9    # "$i$f$mapTo":I
    :cond_4
    move-object/from16 v16, v1

    move-object/from16 v17, v5

    .end local v1    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    .restart local v16    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .restart local v17    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v1, v7

    check-cast v1, Ljava/util/List;

    .line 1918
    nop

    .line 1592
    .end local v6    # "$i$f$map":I
    .end local v17    # "$this$map$iv":Ljava/lang/Iterable;
    move-object/from16 v5, p1

    invoke-virtual {v2, v5, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;Ljava/util/List;)V

    .line 1601
    return-void
.end method

.method private final drawHeader(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V
    .locals 5
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 1604
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1605
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1606
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1607
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41900000    # 18.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->dp(F)F

    move-result v2

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->dp(F)F

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1608
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1609
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sp(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1610
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    if-eqz p2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const/16 v2, 0xbe

    const/16 v3, 0x64

    const/16 v4, 0x46

    goto :goto_1

    :cond_1
    :goto_0
    const/16 v2, 0xaa

    const/16 v3, 0x28

    const/16 v4, 0xf0

    :goto_1
    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1611
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->message:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->dp(F)F

    move-result v1

    const/high16 v2, 0x42600000    # 56.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->dp(F)F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1612
    return-void
.end method

.method private final drawHiddenItems(Landroid/graphics/Canvas;FFF)V
    .locals 18
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "mapLeft"    # F
    .param p3, "mapTop"    # F
    .param p4, "scale"    # F

    .line 1504
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_hidden_items"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 1505
    :cond_0
    const/high16 v1, 0x41800000    # 16.0f

    mul-float v1, v1, p4

    .line 1506
    .local v1, "tileSize":F
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->currentUnclaimedMapItems()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 1907
    .local v3, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v2

    .local v6, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1908
    .local v7, "$i$f$filterTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_1
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    const/4 v11, 0x0

    .line 1506
    .local v11, "$i$a$-filter-FireRedTrackingView$drawHiddenItems$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getKind()Ljava/lang/String;

    move-result-object v12

    const-string v13, "hidden"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    .line 1908
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    .end local v11    # "$i$a$-filter-FireRedTrackingView$drawHiddenItems$1":I
    if-eqz v10, :cond_1

    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1909
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 1907
    nop

    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    check-cast v5, Ljava/lang/Iterable;

    .line 1506
    move-object v2, v5

    .local v2, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 1910
    .local v3, "$i$f$forEach":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    .local v7, "item":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    const/4 v8, 0x0

    .line 1507
    .local v8, "$i$a$-forEach-FireRedTrackingView$drawHiddenItems$2":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getX()I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, 0x3f000000    # 0.5f

    add-float/2addr v9, v10

    mul-float/2addr v9, v1

    add-float v9, p2, v9

    .line 1508
    .local v9, "centerX":F
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getY()I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v11, v10

    mul-float/2addr v11, v1

    add-float v10, p3, v11

    .line 1509
    .local v10, "centerY":F
    const/high16 v11, 0x3fe00000    # 1.75f

    mul-float/2addr v11, v1

    const/high16 v12, 0x41c00000    # 24.0f

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->dp(F)F

    move-result v12

    invoke-static {v11, v12}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 1510
    .local v11, "size":F
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v12, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1511
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->hiddenItemIcon:Landroid/graphics/Bitmap;

    new-instance v13, Landroid/graphics/RectF;

    .line 1512
    const/high16 v14, 0x40000000    # 2.0f

    div-float v15, v11, v14

    sub-float v15, v9, v15

    .line 1513
    div-float v16, v11, v14

    sub-float v4, v10, v16

    .line 1514
    div-float v16, v11, v14

    move/from16 v17, v1

    .end local v1    # "tileSize":F
    .local v17, "tileSize":F
    add-float v1, v9, v16

    .line 1515
    div-float v14, v11, v14

    add-float/2addr v14, v10

    .line 1511
    invoke-direct {v13, v15, v4, v1, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1516
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    .line 1511
    const/4 v4, 0x0

    move-object/from16 v14, p1

    invoke-virtual {v14, v12, v4, v13, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1517
    nop

    .line 1910
    .end local v7    # "item":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    .end local v8    # "$i$a$-forEach-FireRedTrackingView$drawHiddenItems$2":I
    .end local v9    # "centerX":F
    .end local v10    # "centerY":F
    .end local v11    # "size":F
    move/from16 v1, v17

    const/4 v4, 0x1

    .end local v6    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 1911
    .end local v17    # "tileSize":F
    .restart local v1    # "tileSize":F
    :cond_3
    nop

    .line 1518
    .end local v2    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$forEach":I
    return-void
.end method

.method private final drawItemPulses(Landroid/graphics/Canvas;Ljava/util/List;FFF)V
    .locals 21
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "currentSprites"    # Ljava/util/List;
    .param p3, "mapLeft"    # F
    .param p4, "mapTop"    # F
    .param p5, "scale"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;FFF)V"
        }
    .end annotation

    .line 1527
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "show_pickup_items"

    const/4 v5, 0x1

    invoke-virtual {v1, v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    .line 1528
    .local v1, "showPickups":Z
    sget-object v2, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_hidden_items"

    invoke-virtual {v2, v4, v3, v5}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    .line 1529
    .local v2, "showHidden":Z
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1530
    .local v3, "targets":Ljava/util/LinkedHashSet;
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->currentUnclaimedMapItems()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v4

    .line 1531
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda22;

    invoke-direct {v5, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda22;-><init>(ZZ)V

    invoke-static {v4, v5}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v4

    .line 1535
    nop

    .local v4, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/4 v5, 0x0

    .line 1912
    .local v5, "$i$f$forEach":I
    invoke-interface {v4}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    .local v8, "item":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    const/4 v9, 0x0

    .line 1535
    .local v9, "$i$a$-forEach-FireRedTrackingView$drawItemPulses$2":I
    move-object v10, v3

    check-cast v10, Ljava/util/Collection;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getX()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getY()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1912
    .end local v8    # "item":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    .end local v9    # "$i$a$-forEach-FireRedTrackingView$drawItemPulses$2":I
    nop

    .end local v7    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 1913
    :cond_0
    nop

    .line 1536
    .end local v4    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v5    # "$i$f$forEach":I
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getVisiblePickupEventsOnly()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1537
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->currentUnclaimedMapItems()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v4

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda28;

    invoke-direct {v5}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda28;-><init>()V

    .line 1538
    invoke-static {v4, v5}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v4

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda29;

    invoke-direct {v5}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda29;-><init>()V

    .line 1539
    invoke-static {v4, v5}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v4

    .line 1540
    invoke-static {v4}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v4

    goto :goto_1

    .line 1541
    :cond_1
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v4

    .line 1536
    :goto_1
    nop

    .line 1542
    .local v4, "catalogedPickupTiles":Ljava/util/Set;
    if-eqz v1, :cond_3

    iget-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->overworldPlayerDetected:Z

    if-eqz v5, :cond_3

    .line 1543
    move-object/from16 v5, p2

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v5

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda30;

    invoke-direct {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda30;-><init>()V

    .line 1544
    invoke-static {v5, v6}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 1545
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda31;

    invoke-direct {v6, v0, v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda31;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Ljava/util/Set;)V

    invoke-static {v5, v6}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 1548
    nop

    .local v5, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/4 v6, 0x0

    .line 1914
    .local v6, "$i$f$forEach":I
    invoke-interface {v5}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .local v9, "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/4 v10, 0x0

    .line 1548
    .local v10, "$i$a$-forEach-FireRedTrackingView$drawItemPulses$5":I
    move-object v11, v3

    check-cast v11, Ljava/util/Collection;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v12, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1914
    .end local v9    # "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v10    # "$i$a$-forEach-FireRedTrackingView$drawItemPulses$5":I
    nop

    .end local v8    # "element$iv":Ljava/lang/Object;
    goto :goto_2

    .line 1915
    :cond_2
    nop

    .line 1550
    .end local v5    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v6    # "$i$f$forEach":I
    :cond_3
    invoke-virtual {v3}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4

    return-void

    .line 1551
    :cond_4
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x4b0

    rem-long/2addr v5, v7

    long-to-float v5, v5

    const/high16 v6, 0x44960000    # 1200.0f

    div-float/2addr v5, v6

    .line 1552
    .local v5, "phase":F
    const/high16 v6, 0x41800000    # 16.0f

    mul-float v6, v6, p5

    .line 1553
    .local v6, "tileSize":F
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1554
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v7

    const-string v8, "mariomon"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    .line 1555
    .local v7, "mariomonPulse":Z
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v9, 0x40000000    # 2.0f

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->dp(F)F

    move-result v10

    const/high16 v11, 0x3fc00000    # 1.5f

    mul-float v11, v11, p5

    invoke-static {v10, v11}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1556
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v10, 0xff

    const/high16 v11, 0x43660000    # 230.0f

    const/high16 v12, 0x3f800000    # 1.0f

    if-eqz v7, :cond_5

    .line 1557
    sub-float v13, v12, v5

    mul-float/2addr v13, v11

    float-to-int v11, v13

    const/16 v13, 0x55

    const/16 v14, 0xf7

    const/16 v15, 0xa8

    invoke-static {v11, v15, v13, v14}, Landroid/graphics/Color;->argb(IIII)I

    move-result v11

    goto :goto_3

    .line 1559
    :cond_5
    sub-float v13, v12, v5

    mul-float/2addr v13, v11

    float-to-int v11, v13

    const/16 v13, 0xc1

    const/16 v14, 0x1c

    invoke-static {v11, v10, v13, v14}, Landroid/graphics/Color;->argb(IIII)I

    move-result v11

    .line 1556
    :goto_3
    invoke-virtual {v8, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 1564
    nop

    .line 1565
    const v8, 0x3ed70a3d    # 0.42f

    mul-float/2addr v8, v5

    const v11, 0x3f147ae1    # 0.58f

    add-float/2addr v8, v11

    mul-float/2addr v8, v6

    .line 1566
    const/high16 v11, 0x40a00000    # 5.0f

    mul-float v13, v5, v9

    add-float/2addr v13, v11

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->dp(F)F

    move-result v11

    invoke-static {v8, v11}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 1564
    nop

    .line 1568
    .local v8, "baseRadius":F
    if-eqz v7, :cond_6

    goto :goto_4

    :cond_6
    move v9, v12

    :goto_4
    mul-float/2addr v9, v8

    .line 1569
    .local v9, "radius":F
    move-object v11, v3

    check-cast v11, Ljava/lang/Iterable;

    .local v11, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 1916
    .local v12, "$i$f$forEach":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_5
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_7

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Lkotlin/Pair;

    const/16 v16, 0x0

    .line 1569
    .local v16, "$i$a$-forEach-FireRedTrackingView$drawItemPulses$6":I
    invoke-virtual {v15}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->intValue()I

    move-result v10

    .local v10, "x":I
    invoke-virtual {v15}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v15

    .line 1570
    .local v15, "y":I
    nop

    .line 1571
    move/from16 v17, v1

    .end local v1    # "showPickups":Z
    .local v17, "showPickups":Z
    int-to-float v1, v10

    const/high16 v18, 0x3f000000    # 0.5f

    add-float v1, v1, v18

    mul-float/2addr v1, v6

    add-float v1, p3, v1

    .line 1572
    move/from16 v19, v2

    .end local v2    # "showHidden":Z
    .local v19, "showHidden":Z
    int-to-float v2, v15

    add-float v2, v2, v18

    mul-float/2addr v2, v6

    add-float v2, p4, v2

    .line 1573
    nop

    .line 1574
    move-object/from16 v18, v3

    .end local v3    # "targets":Ljava/util/LinkedHashSet;
    .local v18, "targets":Ljava/util/LinkedHashSet;
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    .line 1570
    move-object/from16 v20, v4

    move-object/from16 v4, p1

    .end local v4    # "catalogedPickupTiles":Ljava/util/Set;
    .local v20, "catalogedPickupTiles":Ljava/util/Set;
    invoke-virtual {v4, v1, v2, v9, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1576
    nop

    .line 1916
    .end local v10    # "x":I
    .end local v15    # "y":I
    .end local v16    # "$i$a$-forEach-FireRedTrackingView$drawItemPulses$6":I
    move/from16 v1, v17

    move-object/from16 v3, v18

    move/from16 v2, v19

    move-object/from16 v4, v20

    const/16 v10, 0xff

    .end local v14    # "element$iv":Ljava/lang/Object;
    goto :goto_5

    .line 1917
    .end local v17    # "showPickups":Z
    .end local v18    # "targets":Ljava/util/LinkedHashSet;
    .end local v19    # "showHidden":Z
    .end local v20    # "catalogedPickupTiles":Ljava/util/Set;
    .restart local v1    # "showPickups":Z
    .restart local v2    # "showHidden":Z
    .restart local v3    # "targets":Ljava/util/LinkedHashSet;
    .restart local v4    # "catalogedPickupTiles":Ljava/util/Set;
    :cond_7
    move/from16 v17, v1

    move/from16 v19, v2

    .line 1577
    .end local v1    # "showPickups":Z
    .end local v2    # "showHidden":Z
    .end local v11    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$forEach":I
    .restart local v17    # "showPickups":Z
    .restart local v19    # "showHidden":Z
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1578
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1579
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1580
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v4
    const-string v5, "pokemon_eclat_pourpre"
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-nez v5, :eclat_pulse_check
    const-string v5, "pokemon_team_rocket_edition_dragonsden"
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :eclat_pulse_schedule
    :eclat_pulse_check
    invoke-virtual {v3}, Ljava/util/LinkedHashSet;->isEmpty()Z
    move-result v4
    if-nez v4, :eclat_pulse_done
    :eclat_pulse_schedule
    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isTreJohto:Z
    if-eqz v4, :tre_pulse_schedule
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v4
    iget-wide v6, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treLastMotionInvalidateAt:J
    sub-long/2addr v4, v6
    const-wide/16 v6, 0x32
    cmp-long v4, v4, v6
    if-lez v4, :eclat_pulse_done
    :tre_pulse_schedule
    const-wide/16 v1, 0x21

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->postInvalidateDelayed(J)V

    .line 1581
    :eclat_pulse_done
    return-void
.end method

.method private static final drawItemPulses$lambda$106(ZZLcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;)Z
    .locals 2
    .param p0, "$showPickups"    # Z
    .param p1, "$showHidden"    # Z
    .param p2, "item"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    const-string v0, "item"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1532
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getKind()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pickup"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getKind()Ljava/lang/String;

    move-result-object v0

    const-string v1, "painted"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    if-nez p0, :cond_3

    .line 1533
    :cond_1
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getKind()Ljava/lang/String;

    move-result-object v0

    const-string v1, "hidden"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private static final drawItemPulses$lambda$108(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1538
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getKind()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pickup"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final drawItemPulses$lambda$109(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;)Lkotlin/Pair;
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1539
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getX()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getY()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method

.method private static final drawItemPulses$lambda$110(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z
    .locals 2
    .param p0, "sprite"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    const-string v0, "sprite"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1544
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getCategory()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->PICKUP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final drawItemPulses$lambda$111(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z
    .locals 2
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .param p1, "$catalogedPickupTiles"    # Ljava/util/Set;
    .param p2, "sprite"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    const-string v0, "sprite"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1546
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getVisiblePickupEventsOnly()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private final drawRomObjectLayer(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IILjava/util/List;FFFLcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V
    .locals 31
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "baseMap"    # Landroid/graphics/Bitmap;
    .param p3, "layer"    # Landroid/graphics/Bitmap;
    .param p4, "layerLeft"    # I
    .param p5, "layerTop"    # I
    .param p6, "currentSprites"    # Ljava/util/List;
    .param p7, "mapLeft"    # F
    .param p8, "mapTop"    # F
    .param p9, "scale"    # F
    .param p10, "renderLocation"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Bitmap;",
            "II",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;FFFLcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V"
        }
    .end annotation

    .line 1254
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p3

    move/from16 v11, p4

    move/from16 v12, p5

    const/4 v13, 0x0

    const/4 v14, 0x0

    if-eqz v10, :cond_0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->hasOverworldSprites()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1255
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v13}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1256
    nop

    .line 1257
    nop

    .line 1258
    nop

    .line 1259
    new-instance v0, Landroid/graphics/RectF;

    .line 1260
    int-to-float v1, v11

    mul-float v1, v1, p9

    add-float v1, p7, v1

    .line 1261
    int-to-float v2, v12

    mul-float v2, v2, p9

    add-float v2, p8, v2

    .line 1262
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    add-int/2addr v3, v11

    int-to-float v3, v3

    mul-float v3, v3, p9

    add-float v3, p7, v3

    .line 1263
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    add-int/2addr v4, v12

    int-to-float v4, v4

    mul-float v4, v4, p9

    add-float v4, p8, v4

    .line 1259
    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1265
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    .line 1256
    invoke-virtual {v9, v10, v14, v0, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1271
    :cond_0
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapObjects:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 1272
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda14;

    invoke-direct {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda14;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 1273
    move-object v7, v0

    .local v7, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/4 v15, 0x0

    .line 1893
    .local v15, "$i$f$forEach":I
    invoke-interface {v7}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .local v17, "element$iv":Ljava/lang/Object;
    move-object/from16 v18, v17

    check-cast v18, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    .local v18, "it":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    const/16 v19, 0x0

    .line 1273
    .local v19, "$i$a$-forEach-FireRedTrackingView$drawRomObjectLayer$2":I
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, v18

    move/from16 v4, p7

    move/from16 v5, p8

    move/from16 v6, p9

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->restoreObjectFromBase(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;FFF)V

    .line 1893
    .end local v18    # "it":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    .end local v19    # "$i$a$-forEach-FireRedTrackingView$drawRomObjectLayer$2":I
    nop

    .end local v17    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 1894
    :cond_1
    nop

    .line 1277
    .end local v7    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v15    # "$i$f$forEach":I
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "show_pickup_items"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v15

    .line 1278
    .local v15, "showPickups":Z
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->currentUnclaimedMapItems()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v7

    .line 1279
    .local v7, "unclaimed":Ljava/util/Set;
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapItems:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 1280
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda18;

    invoke-direct {v1, v15, v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda18;-><init>(ZLjava/util/Set;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 1281
    move-object/from16 v16, v0

    .local v16, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/16 v17, 0x0

    .line 1895
    .local v17, "$i$f$forEach":I
    invoke-interface/range {v16 .. v16}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_1
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    .local v19, "element$iv":Ljava/lang/Object;
    move-object/from16 v20, v19

    check-cast v20, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    .local v20, "item":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    const/16 v21, 0x0

    .line 1281
    .local v21, "$i$a$-forEach-FireRedTrackingView$drawRomObjectLayer$4":I
    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getX()I

    move-result v3

    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getY()I

    move-result v4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v5, p7

    move/from16 v6, p8

    move-object/from16 v22, v7

    .end local v7    # "unclaimed":Ljava/util/Set;
    .local v22, "unclaimed":Ljava/util/Set;
    move/from16 v7, p9

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->restoreTileFromBase(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IIFFF)V

    .line 1895
    .end local v20    # "item":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    .end local v21    # "$i$a$-forEach-FireRedTrackingView$drawRomObjectLayer$4":I
    move-object/from16 v7, v22

    .end local v19    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 1896
    .end local v22    # "unclaimed":Ljava/util/Set;
    .restart local v7    # "unclaimed":Ljava/util/Set;
    :cond_2
    move-object/from16 v22, v7

    .line 1283
    .end local v7    # "unclaimed":Ljava/util/Set;
    .end local v16    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v17    # "$i$f$forEach":I
    .restart local v22    # "unclaimed":Ljava/util/Set;
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->hasOverworldSprites()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1284
    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->overworldPlayerDetected:Z

    if-eqz v0, :cond_3

    .line 1285
    move-object/from16 v0, p6

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda19;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda19;-><init>()V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda20;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda20;-><init>()V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v0

    goto :goto_2

    .line 1286
    :cond_3
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v0

    .line 1284
    :goto_2
    nop

    .line 1287
    .local v0, "liveLocalIds":Ljava/util/Set;
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v1
    move-object/from16 v2, p10
    invoke-static {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->mergeRememberedActiveLocalIds(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/util/Set;)Ljava/util/Set;
    move-result-object v0

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapObjects:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda21;

    invoke-direct {v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda21;-><init>()V

    .line 1288
    invoke-static {v1, v2}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda23;

    invoke-direct {v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda23;-><init>()V

    .line 1289
    invoke-static {v1, v2}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda24;

    invoke-direct {v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda24;-><init>()V

    .line 1293
    invoke-static {v1, v2}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 1294
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda25;

    invoke-direct {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda25;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)V

    invoke-static {v1, v2}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 1295
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda26;

    invoke-direct {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda26;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)V

    invoke-static {v1, v2}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 1296
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda27;

    invoke-direct {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda27;-><init>(Ljava/util/Set;)V

    invoke-static {v1, v2}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 1297
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda15;

    invoke-direct {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda15;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;)V

    invoke-static {v1, v2}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 1306
    invoke-static {v1}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v1

    .line 1287
    nop

    .line 1307
    .local v1, "authoredObjects":Ljava/util/List;
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 1897
    .local v3, "$i$f$forEach":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_11

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    .local v6, "objectEvent":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    const/4 v7, 0x0

    .line 1308
    .local v7, "$i$a$-forEach-FireRedTrackingView$drawRomObjectLayer$5":I
    iget-object v14, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

    if-eqz v14, :cond_4

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getGraphicsId()I

    move-result v13

    invoke-virtual {v14, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->resolvedGraphicsId(I)I

    move-result v13

    goto :goto_4

    .line 1309
    :cond_4
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getGraphicsId()I

    move-result v13

    .line 1308
    :goto_4
    nop

    .line 1315
    .local v13, "resolvedGraphicsId":I
    iget-object v14, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v14

    move-object/from16 v18, v0

    .end local v0    # "liveLocalIds":Ljava/util/Set;
    .local v18, "liveLocalIds":Ljava/util/Set;
    const-string v0, "mariomon"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1319
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getGraphicsId()I

    move-result v14

    invoke-direct {v8, v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mariomonStaticGraphicsId(I)I

    move-result v14

    invoke-virtual {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprite(I)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_6

    .line 1320
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

    if-eqz v0, :cond_5

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getGraphicsId()I

    move-result v14

    invoke-virtual {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->learnedSprite(I)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object/from16 v19, v1

    goto :goto_5

    :cond_5
    move-object/from16 v19, v1

    const/4 v0, 0x0

    goto :goto_5

    .line 1319
    :cond_6
    move-object/from16 v19, v1

    goto :goto_5

    .line 1322
    :cond_7
    const-string v0, "pokemon_lazarus"
    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :lazarus_regular_object_bitmap
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getGraphicsId()I
    move-result v0
    const/16 v14, 0x3b
    if-ne v0, v14, :lazarus_not_item_ball
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    const/16 v14, 0x36
    invoke-virtual {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprite(I)Landroid/graphics/Bitmap;
    move-result-object v0
    move-object/from16 v19, v1
    goto :goto_5
    :lazarus_not_item_ball
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    if-eqz v0, :lazarus_regular_object_bitmap
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v14
    if-nez v14, :lazarus_regular_object_bitmap
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v14
    const/16 v0, 0x39
    if-ne v14, v0, :lazarus_regular_object_bitmap
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getLocalId()I
    move-result v0
    if-lez v0, :lazarus_regular_object_bitmap
    const/4 v14, 0x2
    if-gt v0, v14, :lazarus_regular_object_bitmap
    move-object/from16 v19, v1
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;
    if-eqz v0, :lazarus_no_learned_rock
    invoke-virtual {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->learnedSprite(I)Landroid/graphics/Bitmap;
    move-result-object v0
    goto :goto_5
    :lazarus_no_learned_rock
    const/4 v0, 0x0
    goto :goto_5

    :lazarus_regular_object_bitmap
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

    if-eqz v0, :cond_8

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getLocalId()I

    move-result v14

    invoke-virtual {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->lastFacingDirection(I)Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_9

    .line 1323
    :cond_8
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getMovementType()I

    move-result v0

    invoke-direct {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->authoredFacingDirection(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1322
    :cond_9
    nop

    .line 1323
    if-eqz v0, :cond_a

    .line 1322
    nop

    .line 1323
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .local v0, "direction":I
    const/4 v14, 0x0

    .line 1324
    .local v14, "$i$a$-let-FireRedTrackingView$drawRomObjectLayer$5$bitmap$1":I
    move-object/from16 v19, v1

    .end local v1    # "authoredObjects":Ljava/util/List;
    .local v19, "authoredObjects":Ljava/util/List;
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v1, v13, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprite(II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1323
    .end local v0    # "direction":I
    .end local v14    # "$i$a$-let-FireRedTrackingView$drawRomObjectLayer$5$bitmap$1":I
    nop

    .line 1322
    if-eqz v0, :cond_b

    goto :goto_5

    .line 1323
    .end local v19    # "authoredObjects":Ljava/util/List;
    .restart local v1    # "authoredObjects":Ljava/util/List;
    :cond_a
    move-object/from16 v19, v1

    .line 1325
    .end local v1    # "authoredObjects":Ljava/util/List;
    .restart local v19    # "authoredObjects":Ljava/util/List;
    :cond_b
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprite(I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1322
    if-nez v0, :cond_d

    .line 1326
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

    if-eqz v0, :cond_c

    invoke-virtual {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->learnedSprite(I)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_5

    :cond_c
    const/4 v0, 0x0

    .line 1315
    :cond_d
    :goto_5
    if-nez v0, :cond_e

    .line 1327
    move-object/from16 v24, v2

    move/from16 v21, v3

    move-object/from16 v26, v4

    move-object/from16 v27, v5

    const/4 v6, 0x0

    goto/16 :goto_8

    .line 1332
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    :cond_e
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastKnownObjectPositions:Ljava/util/Map;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getLocalId()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v1, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/Pair;

    .line 1333
    .local v1, "position":Lkotlin/Pair;
    if-eqz v1, :cond_f

    invoke-virtual {v1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->intValue()I

    move-result v14

    goto :goto_6

    :cond_f
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getX()I

    move-result v14

    .line 1334
    .local v14, "objectX":I
    :goto_6
    if-eqz v1, :cond_10

    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Ljava/lang/Number;

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Number;->intValue()I

    move-result v20

    goto :goto_7

    :cond_10
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getY()I

    move-result v20

    :goto_7
    move/from16 v21, v20

    .line 1335
    .local v21, "objectY":I
    const/high16 v20, 0x41800000    # 16.0f

    mul-float v20, v20, p9

    .line 1336
    .local v20, "tileSize":F
    move-object/from16 v23, v1

    .end local v1    # "position":Lkotlin/Pair;
    .local v23, "position":Lkotlin/Pair;
    int-to-float v1, v14

    const/high16 v24, 0x3f000000    # 0.5f

    add-float v1, v1, v24

    mul-float v1, v1, v20

    add-float v1, p7, v1

    .line 1337
    .local v1, "centerX":F
    move-object/from16 v24, v2

    move/from16 v2, v21

    move/from16 v21, v3

    .end local v3    # "$i$f$forEach":I
    .local v2, "objectY":I
    .local v21, "$i$f$forEach":I
    .local v24, "$this$forEach$iv":Ljava/lang/Iterable;
    int-to-float v3, v2

    const/high16 v25, 0x3f800000    # 1.0f

    add-float v3, v3, v25

    mul-float v3, v3, v20

    add-float v3, p8, v3

    .line 1338
    .local v3, "feetY":F
    move/from16 v25, v2

    .end local v2    # "objectY":I
    .local v25, "objectY":I
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, p9

    .line 1339
    .local v2, "width":F
    move-object/from16 v26, v4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, p9

    .line 1340
    .local v4, "height":F
    move-object/from16 v27, v5

    .end local v5    # "element$iv":Ljava/lang/Object;
    .local v27, "element$iv":Ljava/lang/Object;
    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v28, v6

    const/4 v6, 0x0

    .end local v6    # "objectEvent":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    .local v28, "objectEvent":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1341
    new-instance v5, Landroid/graphics/RectF;

    .line 1342
    const/high16 v17, 0x40000000    # 2.0f

    div-float v29, v2, v17

    sub-float v6, v1, v29

    .line 1343
    move/from16 v29, v7

    .end local v7    # "$i$a$-forEach-FireRedTrackingView$drawRomObjectLayer$5":I
    .local v29, "$i$a$-forEach-FireRedTrackingView$drawRomObjectLayer$5":I
    sub-float v7, v3, v4

    .line 1344
    div-float v17, v2, v17

    move/from16 v30, v2

    .end local v2    # "width":F
    .local v30, "width":F
    add-float v2, v1, v17

    .line 1345
    nop

    .line 1341
    invoke-direct {v5, v6, v7, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1346
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    .line 1341
    const/4 v6, 0x0

    invoke-virtual {v9, v0, v6, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1347
    nop

    .line 1897
    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    .end local v1    # "centerX":F
    .end local v3    # "feetY":F
    .end local v4    # "height":F
    .end local v13    # "resolvedGraphicsId":I
    .end local v14    # "objectX":I
    .end local v20    # "tileSize":F
    .end local v23    # "position":Lkotlin/Pair;
    .end local v25    # "objectY":I
    .end local v28    # "objectEvent":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    .end local v29    # "$i$a$-forEach-FireRedTrackingView$drawRomObjectLayer$5":I
    .end local v30    # "width":F
    :goto_8
    move-object v14, v6

    move-object/from16 v0, v18

    move-object/from16 v1, v19

    move/from16 v3, v21

    move-object/from16 v2, v24

    move-object/from16 v4, v26

    const/4 v13, 0x0

    .end local v27    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_3

    .line 1898
    .end local v18    # "liveLocalIds":Ljava/util/Set;
    .end local v19    # "authoredObjects":Ljava/util/List;
    .end local v21    # "$i$f$forEach":I
    .end local v24    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v0, "liveLocalIds":Ljava/util/Set;
    .local v1, "authoredObjects":Ljava/util/List;
    .local v2, "$this$forEach$iv":Ljava/lang/Iterable;
    .local v3, "$i$f$forEach":I
    :cond_11
    move-object/from16 v18, v0

    move-object/from16 v19, v1

    move-object/from16 v24, v2

    move/from16 v21, v3

    .end local v0    # "liveLocalIds":Ljava/util/Set;
    .end local v1    # "authoredObjects":Ljava/util/List;
    .end local v2    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$forEach":I
    goto/16 :goto_b

    .line 1351
    :cond_12
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapObjects:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$associateBy$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1899
    .local v1, "$i$f$associateBy":I
    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-static {v2}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    .line 1900
    .local v2, "capacity$iv":I
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v3, Ljava/util/Map;

    .local v3, "destination$iv$iv":Ljava/util/Map;
    move-object v4, v0

    .local v4, "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1901
    .local v5, "$i$f$associateByTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_9
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_13

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 1902
    .local v7, "element$iv$iv":Ljava/lang/Object;
    move-object v13, v7

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    .local v13, "p0":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    const/4 v14, 0x0

    .local v14, "$i$f$drawRomObjectLayer$stub_for_inlining$100":I
    const/16 v16, 0x0

    .line 1351
    .local v16, "$i$a$-associateBy-FireRedTrackingView$drawRomObjectLayer$byLocalId$1":I
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getLocalId()I

    move-result v13

    .end local v13    # "p0":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    .end local v14    # "$i$f$drawRomObjectLayer$stub_for_inlining$100":I
    .end local v16    # "$i$a$-associateBy-FireRedTrackingView$drawRomObjectLayer$byLocalId$1":I
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    .line 1902
    invoke-interface {v3, v13, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    .line 1904
    .end local v7    # "element$iv$iv":Ljava/lang/Object;
    :cond_13
    nop

    .line 1900
    .end local v3    # "destination$iv$iv":Ljava/util/Map;
    .end local v4    # "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$associateByTo":I
    nop

    .line 1351
    .end local v0    # "$this$associateBy$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$associateBy":I
    .end local v2    # "capacity$iv":I
    move-object v7, v3

    .line 1352
    .local v7, "byLocalId":Ljava/util/Map;
    move-object/from16 v0, p6

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda16;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda16;-><init>()V

    .line 1353
    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 1354
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda17;

    invoke-direct {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda17;-><init>(Ljava/util/Map;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->mapNotNull(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 1355
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$drawRomObjectLayer$8;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$drawRomObjectLayer$8;

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->distinctBy(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 1356
    move-object v13, v0

    .local v13, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/4 v14, 0x0

    .line 1905
    .local v14, "$i$f$forEach":I
    invoke-interface {v13}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_a
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .local v17, "element$iv":Ljava/lang/Object;
    move-object/from16 v18, v17

    check-cast v18, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    .local v18, "it":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    const/16 v19, 0x0

    .line 1356
    .local v19, "$i$a$-forEach-FireRedTrackingView$drawRomObjectLayer$9":I
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, v18

    move/from16 v4, p7

    move/from16 v5, p8

    move/from16 v6, p9

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->restoreObjectFromBase(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;FFF)V

    .line 1905
    .end local v18    # "it":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    .end local v19    # "$i$a$-forEach-FireRedTrackingView$drawRomObjectLayer$9":I
    nop

    .end local v17    # "element$iv":Ljava/lang/Object;
    goto :goto_a

    .line 1906
    :cond_14
    nop

    .line 1358
    .end local v7    # "byLocalId":Ljava/util/Map;
    .end local v13    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v14    # "$i$f$forEach":I
    :goto_b
    return-void
.end method

.method private static final drawRomObjectLayer$lambda$101(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1353
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getCategory()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->CHARACTER:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final drawRomObjectLayer$lambda$102(Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    .locals 1
    .param p0, "$byLocalId"    # Ljava/util/Map;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1354
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    return-object v0
.end method

.method private static final drawRomObjectLayer$lambda$83(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 4
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1272
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->isScriptPlaceholder()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_2

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getFlag()I

    move-result v0

    const/4 v2, 0x0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->flags:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getFlag()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;->isSet(I)Z

    move-result v0

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :cond_2
    :goto_1
    return v1
.end method

.method private static final drawRomObjectLayer$lambda$85(ZLjava/util/Set;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;)Z
    .locals 2
    .param p0, "$showPickups"    # Z
    .param p1, "$unclaimed"    # Ljava/util/Set;
    .param p2, "it"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1280
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getKind()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pickup"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p0, :cond_0

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final drawRomObjectLayer$lambda$87(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1285
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private static final drawRomObjectLayer$lambda$88(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)I
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1285
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v0

    return v0
.end method

.method private static final drawRomObjectLayer$lambda$89(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1288
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getLocalId()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final drawRomObjectLayer$lambda$90(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1289
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->isScriptPlaceholder()Z

    move-result v0

    return v0
.end method

.method private static final drawRomObjectLayer$lambda$91(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1293
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getMovementType()I

    move-result v0

    const/16 v1, 0x4c

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final drawRomObjectLayer$lambda$92(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 4
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1294
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getFlag()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->flags:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getFlag()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;->isSet(I)Z

    move-result v0

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    move v1, v2

    :cond_1
    return v1
.end method

.method private static final drawRomObjectLayer$lambda$93(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 2
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1295
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mariomon"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getTrainerType()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final drawRomObjectLayer$lambda$94(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 1
    .param p0, "$liveLocalIds"    # Ljava/util/Set;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1296
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final drawRomObjectLayer$lambda$97(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 8
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .param p1, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    const-string v0, "objectEvent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v0
    const-string v2, "pokemon_lazarus"
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :lazarus_distant_done

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    if-eqz v0, :lazarus_distant_false
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapItems:Ljava/util/List;
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3

    :lazarus_pickup_check
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :lazarus_pickup_checked
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getKind()Ljava/lang/String;
    move-result-object v5
    const-string v6, "pickup"
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :lazarus_pickup_check
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getX()I
    move-result v5
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getX()I
    move-result v6
    if-ne v5, v6, :lazarus_pickup_check
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getY()I
    move-result v5
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getY()I
    move-result v6
    if-ne v5, v6, :lazarus_pickup_check
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getFlag()I
    move-result v5
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getFlag()I
    move-result v6
    if-ne v5, v6, :lazarus_pickup_check
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->unclaimedMapItems:Ljava/util/List;
    invoke-interface {v7, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :lazarus_distant_false
    goto :lazarus_pickup_checked

    :lazarus_pickup_checked
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v2
    if-nez v2, :lazarus_not_palace_placeholder
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v2
    const/16 v3, 0x39
    if-ne v2, v3, :lazarus_not_palace_placeholder
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getLocalId()I
    move-result v2
    const/4 v3, 0x3
    if-lt v2, v3, :lazarus_not_palace_placeholder
    const/16 v3, 0xa
    if-le v2, v3, :lazarus_distant_false

    :lazarus_not_palace_placeholder
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v2
    if-nez v2, :lazarus_not_route_actor
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v2
    const/16 v3, 0x41
    if-ne v2, v3, :lazarus_not_route_actor
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getLocalId()I
    move-result v2
    const/4 v3, 0x6
    if-lt v2, v3, :lazarus_not_route_actor
    const/16 v3, 0x8
    if-le v2, v3, :lazarus_distant_true

    :lazarus_not_route_actor
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getX()I
    move-result v2
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I
    move-result v2
    const/16 v3, 0x7
    if-gt v2, v3, :lazarus_distant_true
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getY()I
    move-result v2
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I
    move-result v0
    sub-int/2addr v2, v0
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I
    move-result v2
    const/16 v3, 0x5
    if-gt v2, v3, :lazarus_distant_true

    :lazarus_distant_false
    const/4 v0, 0x0
    return v0

    :lazarus_distant_true
    const/4 v0, 0x1
    return v0

    :lazarus_distant_done

    .line 1298
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getRenderInactiveAuthoredObjects()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_5

    .line 1299
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getRenderDistantAuthoredObjectsBeyondTiles()Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .local v0, "distance":I
    const/4 v3, 0x0

    .line 1300
    .local v3, "$i$a$-let-FireRedTrackingView$drawRomObjectLayer$authoredObjects$7$1":I
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    if-eqz v4, :cond_2

    .local v4, "currentLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    const/4 v5, 0x0

    .line 1301
    .local v5, "$i$a$-let-FireRedTrackingView$drawRomObjectLayer$authoredObjects$7$1$1":I
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getX()I

    move-result v6

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v7

    sub-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    if-gt v6, v0, :cond_1

    .line 1302
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getY()I

    move-result v6

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v7

    sub-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    if-le v6, v0, :cond_0

    goto :goto_0

    :cond_0
    move v4, v2

    goto :goto_1

    :cond_1
    :goto_0
    move v4, v1

    .end local v4    # "currentLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .end local v5    # "$i$a$-let-FireRedTrackingView$drawRomObjectLayer$authoredObjects$7$1$1":I
    :goto_1
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 1300
    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    .line 1303
    :goto_2
    nop

    .line 1299
    .end local v0    # "distance":I
    .end local v3    # "$i$a$-let-FireRedTrackingView$drawRomObjectLayer$authoredObjects$7$1":I
    nop

    .line 1304
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 1299
    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    goto :goto_3

    :cond_3
    move v0, v2

    :goto_3
    if-eqz v0, :cond_4

    goto :goto_4

    :cond_4
    move v1, v2

    goto :goto_5

    :cond_5
    :goto_4
    nop

    .line 1304
    :goto_5
    return v1
.end method

.method private final drawSprites(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/util/List;FFF)V
    .locals 35
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .param p3, "currentSprites"    # Ljava/util/List;
    .param p4, "left"    # F
    .param p5, "top"    # F
    .param p6, "scale"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;FFF)V"
        }
    .end annotation

    .line 1170
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapObjects:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$associateBy$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 1873
    .local v3, "$i$f$associateBy":I
    const/16 v4, 0xa

    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-static {v4}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v4

    const/16 v5, 0x10

    invoke-static {v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v4

    .line 1874
    .local v4, "capacity$iv":I
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5, v4}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v5, Ljava/util/Map;

    .local v5, "destination$iv$iv":Ljava/util/Map;
    move-object v6, v2

    .local v6, "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1875
    .local v7, "$i$f$associateByTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_0

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 1876
    .local v9, "element$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    .local v10, "p0":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    const/4 v11, 0x0

    .local v11, "$i$f$drawSprites$stub_for_inlining$76":I
    const/4 v12, 0x0

    .line 1170
    .local v12, "$i$a$-associateBy-FireRedTrackingView$drawSprites$objectsByLocalId$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getLocalId()I

    move-result v10

    .end local v10    # "p0":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    .end local v11    # "$i$f$drawSprites$stub_for_inlining$76":I
    .end local v12    # "$i$a$-associateBy-FireRedTrackingView$drawSprites$objectsByLocalId$1":I
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 1876
    invoke-interface {v5, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1878
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_0
    nop

    .line 1874
    .end local v5    # "destination$iv$iv":Ljava/util/Map;
    .end local v6    # "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$associateByTo":I
    nop

    .line 1170
    .end local v2    # "$this$associateBy$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$associateBy":I
    .end local v4    # "capacity$iv":I
    move-object v2, v5

    .line 1171
    .local v2, "objectsByLocalId":Ljava/util/Map;
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSceneLayout()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getFollowerLocalId()Ljava/lang/Integer;

    move-result-object v3

    .line 1172
    .local v3, "trustedFollowerLocalId":Ljava/lang/Integer;
    sget-object v4, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "getContext(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "show_pickup_items"

    const/4 v7, 0x1

    invoke-virtual {v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v4

    .line 1173
    .local v4, "showPickups":Z
    move-object/from16 v5, p3

    check-cast v5, Ljava/lang/Iterable;

    .line 1174
    nop

    .local v5, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1879
    .local v6, "$i$f$filterNot":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v5

    .local v9, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 1880
    .local v10, "$i$f$filterNotTo":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv$iv":Ljava/lang/Object;
    move-object v14, v12

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .local v14, "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/4 v15, 0x0

    .line 1175
    .local v15, "$i$a$-filterNot-FireRedTrackingView$drawSprites$sprites$1":I
    if-nez v4, :cond_1

    .line 1176
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getCategory()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v13

    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->PICKUP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    if-ne v13, v7, :cond_1

    const/4 v13, 0x1

    goto :goto_2

    :cond_1
    const/4 v13, 0x0

    .line 1880
    .end local v14    # "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v15    # "$i$a$-filterNot-FireRedTrackingView$drawSprites$sprites$1":I
    :goto_2
    if-nez v13, :cond_2

    invoke-interface {v8, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_2
    const/4 v7, 0x1

    goto :goto_1

    .line 1881
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$filterNotTo":I
    move-object v7, v8

    check-cast v7, Ljava/util/List;

    .line 1879
    nop

    .end local v5    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterNot":I
    check-cast v7, Ljava/lang/Iterable;

    .line 1181
    move-object v5, v7

    .local v5, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1882
    .local v6, "$i$f$filter":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v5

    .local v8, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 1883
    .local v9, "$i$f$filterTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_4
    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .local v12, "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/4 v13, 0x0

    .line 1182
    .local v13, "$i$a$-filter-FireRedTrackingView$drawSprites$sprites$2":I
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v14

    if-nez v14, :cond_6

    iget-boolean v14, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->overworldPlayerDetected:Z

    if-nez v14, :cond_6

    .line 1183
    if-eqz v3, :cond_5

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v14

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-ne v14, v15, :cond_5

    goto :goto_4

    :cond_5
    const/4 v12, 0x0

    goto :goto_5

    :cond_6
    :goto_4
    const/4 v12, 0x1

    .line 1883
    .end local v12    # "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v13    # "$i$a$-filter-FireRedTrackingView$drawSprites$sprites$2":I
    :goto_5
    if-eqz v12, :cond_4

    invoke-interface {v7, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1884
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    :cond_7
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$filterTo":I
    check-cast v7, Ljava/util/List;

    .line 1882
    nop

    .end local v5    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filter":I
    check-cast v7, Ljava/lang/Iterable;

    .line 1185
    move-object v5, v7

    .local v5, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1885
    .local v6, "$i$f$filterNot":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .restart local v7    # "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v5

    .local v8, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 1886
    .local v9, "$i$f$filterNotTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_6
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_f

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .restart local v11    # "element$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .restart local v12    # "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/4 v13, 0x0

    .line 1186
    .local v13, "$i$a$-filterNot-FireRedTrackingView$drawSprites$sprites$3":I
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v14

    if-eqz v14, :cond_8

    move-object/from16 v18, v2

    move-object/from16 v19, v3

    const/4 v2, 0x0

    const/4 v3, 0x1

    goto :goto_9

    .line 1187
    :cond_8
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v2, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    .line 1188
    if-eqz v14, :cond_d

    .line 1187
    nop

    .line 1188
    nop

    .line 1849
    .local v14, "it":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    const/4 v15, 0x0

    .line 1188
    .local v15, "$i$a$-let-FireRedTrackingView$drawSprites$sprites$3$1":I
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getFlag()I

    move-result v18

    if-lez v18, :cond_b

    move-object/from16 v18, v2

    .end local v2    # "objectsByLocalId":Ljava/util/Map;
    .local v18, "objectsByLocalId":Ljava/util/Map;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->flags:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;

    if-eqz v2, :cond_9

    move-object/from16 v19, v3

    .end local v3    # "trustedFollowerLocalId":Ljava/lang/Integer;
    .local v19, "trustedFollowerLocalId":Ljava/lang/Integer;
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getFlag()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;->isSet(I)Z

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_a

    move v2, v3

    goto :goto_7

    .end local v19    # "trustedFollowerLocalId":Ljava/lang/Integer;
    .restart local v3    # "trustedFollowerLocalId":Ljava/lang/Integer;
    :cond_9
    move-object/from16 v19, v3

    const/4 v3, 0x1

    .end local v3    # "trustedFollowerLocalId":Ljava/lang/Integer;
    .restart local v19    # "trustedFollowerLocalId":Ljava/lang/Integer;
    :cond_a
    const/4 v2, 0x0

    :goto_7
    if-eqz v2, :cond_c

    move v2, v3

    goto :goto_8

    .end local v18    # "objectsByLocalId":Ljava/util/Map;
    .end local v19    # "trustedFollowerLocalId":Ljava/lang/Integer;
    .restart local v2    # "objectsByLocalId":Ljava/util/Map;
    .restart local v3    # "trustedFollowerLocalId":Ljava/lang/Integer;
    :cond_b
    move-object/from16 v18, v2

    move-object/from16 v19, v3

    const/4 v3, 0x1

    .end local v2    # "objectsByLocalId":Ljava/util/Map;
    .end local v3    # "trustedFollowerLocalId":Ljava/lang/Integer;
    .restart local v18    # "objectsByLocalId":Ljava/util/Map;
    .restart local v19    # "trustedFollowerLocalId":Ljava/lang/Integer;
    :cond_c
    const/4 v2, 0x0

    .line 1187
    .end local v14    # "it":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    .end local v15    # "$i$a$-let-FireRedTrackingView$drawSprites$sprites$3$1":I
    :goto_8
    goto :goto_9

    .line 1189
    .end local v18    # "objectsByLocalId":Ljava/util/Map;
    .end local v19    # "trustedFollowerLocalId":Ljava/lang/Integer;
    .restart local v2    # "objectsByLocalId":Ljava/util/Map;
    .restart local v3    # "trustedFollowerLocalId":Ljava/lang/Integer;
    :cond_d
    move-object/from16 v18, v2

    move-object/from16 v19, v3

    const/4 v3, 0x1

    .end local v2    # "objectsByLocalId":Ljava/util/Map;
    .end local v3    # "trustedFollowerLocalId":Ljava/lang/Integer;
    .restart local v18    # "objectsByLocalId":Ljava/util/Map;
    .restart local v19    # "trustedFollowerLocalId":Ljava/lang/Integer;
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v14

    const-string v15, "pokemon_hearth"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :hearth_keep_nearby_unmatched_sprite

    if-eqz v19, :hearth_check_unmatched_category

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v14

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-eq v14, v15, :hearth_keep_nearby_unmatched_sprite

    :hearth_check_unmatched_category
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getCategory()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v14

    sget-object v15, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->PICKUP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    if-eq v14, v15, :hearth_drop_stale_unmatched_sprite

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v14

    if-eqz v14, :hearth_check_unmatched_position

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    const/16 v14, 0x30

    if-gt v15, v14, :hearth_drop_stale_unmatched_sprite

    :hearth_check_unmatched_position
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v14

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v15

    sub-int/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    const/4 v15, 0x3

    if-gt v14, v15, :hearth_drop_stale_unmatched_sprite

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v14

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v15

    sub-int/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    const/4 v15, 0x3

    if-gt v14, v15, :hearth_drop_stale_unmatched_sprite

    :hearth_keep_nearby_unmatched_sprite
    const/4 v2, 0x0

    goto :goto_9

    :hearth_drop_stale_unmatched_sprite
    const/4 v2, 0x1

    .line 1190
    :goto_9
    nop

    .line 1886
    .end local v12    # "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v13    # "$i$a$-filterNot-FireRedTrackingView$drawSprites$sprites$3":I
    if-nez v2, :cond_e

    invoke-interface {v7, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_e
    move-object/from16 v2, v18

    move-object/from16 v3, v19

    goto :goto_6

    .line 1887
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    .end local v18    # "objectsByLocalId":Ljava/util/Map;
    .end local v19    # "trustedFollowerLocalId":Ljava/lang/Integer;
    .restart local v2    # "objectsByLocalId":Ljava/util/Map;
    .restart local v3    # "trustedFollowerLocalId":Ljava/lang/Integer;
    :cond_f
    move-object/from16 v18, v2

    move-object/from16 v19, v3

    const/4 v3, 0x1

    .end local v2    # "objectsByLocalId":Ljava/util/Map;
    .end local v3    # "trustedFollowerLocalId":Ljava/lang/Integer;
    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$filterNotTo":I
    .restart local v18    # "objectsByLocalId":Ljava/util/Map;
    .restart local v19    # "trustedFollowerLocalId":Ljava/lang/Integer;
    move-object v2, v7

    check-cast v2, Ljava/util/List;

    .line 1885
    nop

    .line 1185
    .end local v5    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterNot":I
    nop

    .line 1173
    nop

    .line 1192
    .local v2, "sprites":Ljava/util/List;
    iget-boolean v11, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isTreJohto:Z
    if-eqz v11, :tre_player_native_list_ready
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treNativeMotion:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;
    if-eqz v11, :tre_player_native_list_ready
    move-object/from16 v12, p2
    invoke-virtual {v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->playerFrame(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Landroid/graphics/Bitmap;
    move-result-object v12
    invoke-static {v2, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPlayerRender;->preferNativeFrame(Ljava/util/List;Landroid/graphics/Bitmap;)Ljava/util/List;
    move-result-object v2
    :tre_player_native_list_ready
    move-object v5, v2

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$none$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1888
    .local v6, "$i$f$none":I
    instance-of v7, v5, Ljava/util/Collection;

    if-eqz v7, :cond_10

    move-object v7, v5

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_10

    move v7, v3

    goto :goto_a

    .line 1889
    :cond_10
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_11
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_12

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .local v9, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/4 v10, 0x0

    .local v10, "$i$f$drawSprites$stub_for_inlining$81":I
    const/4 v11, 0x0

    .line 1192
    .local v11, "$i$a$-none-FireRedTrackingView$drawSprites$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v9

    .line 1889
    .end local v9    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v10    # "$i$f$drawSprites$stub_for_inlining$81":I
    .end local v11    # "$i$a$-none-FireRedTrackingView$drawSprites$1":I
    if-eqz v9, :cond_11

    const/4 v7, 0x0

    goto :goto_a

    .line 1890
    .end local v8    # "element$iv":Ljava/lang/Object;
    :cond_12
    move v7, v3

    .line 1192
    .end local v5    # "$this$none$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$none":I
    :goto_a
    const/4 v3, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f000000    # 0.5f

    const/high16 v8, 0x40000000    # 2.0f

    const/high16 v9, 0x41800000    # 16.0f

    if-eqz v7, :cond_14

    .line 1193
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->playerBitmap:Landroid/graphics/Bitmap;
    iget-boolean v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isTreJohto:Z
    if-eqz v12, :tre_player_native_bitmap_ready
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treNativeMotion:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;
    if-eqz v12, :tre_player_native_bitmap_ready
    move-object/from16 v13, p2
    invoke-virtual {v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->playerFrame(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Landroid/graphics/Bitmap;
    move-result-object v13
    if-eqz v13, :tre_player_native_bitmap_ready
    move-object v7, v13
    :tre_player_native_bitmap_ready

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v12

    const-string v13, "pokemon_dreamstone_mysteries"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :rom_fallback_player

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v12

    const-string v13, "pokemon_elite_redux"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :rom_fallback_player

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v12

    const-string v13, "pokemon_hearth"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :dreamstone_fallback_player_done

    :rom_fallback_player

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprite(I)Landroid/graphics/Bitmap;

    move-result-object v12

    if-eqz v12, :dreamstone_fallback_player_done

    move-object v7, v12

    :dreamstone_fallback_player_done
    move-object/from16 v12, p2
    const/4 v13, 0x0
    invoke-static {v0, v13, v12, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->frame(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v7

    .line 1194
    .local v7, "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v10

    move-object/from16 v12, p2
    invoke-direct {v0, v10, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatDisplayX(ILcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)F
    move-result v10

    add-float/2addr v10, v6

    mul-float/2addr v10, v9

    mul-float v10, v10, p6

    add-float v10, p4, v10

    .line 1195
    .local v10, "centerX":F
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v11

    move-object/from16 v12, p2
    invoke-direct {v0, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatDisplayY(ILcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)F
    move-result v11

    add-float/2addr v11, v5

    mul-float/2addr v11, v9

    mul-float v11, v11, p6

    add-float v11, p5, v11

    .line 1196
    .local v11, "feetY":F
    if-eqz v7, :cond_13

    .line 1197
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    int-to-float v12, v12

    mul-float v12, v12, p6

    .line 1198
    .local v12, "spriteWidth":F
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    mul-float v13, v13, p6

    .line 1199
    .local v13, "spriteHeight":F
    new-instance v14, Landroid/graphics/RectF;

    .line 1200
    div-float v15, v12, v8

    sub-float v15, v10, v15

    .line 1201
    sub-float v5, v11, v13

    .line 1202
    div-float v17, v12, v8

    add-float v8, v10, v17

    .line 1203
    nop

    .line 1199
    invoke-direct {v14, v15, v5, v8, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1204
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    .line 1199
    invoke-virtual {v1, v7, v3, v14, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    move-object/from16 v27, p0
    move-object/from16 v28, p1
    const/16 v29, 0x0
    move-object/from16 v30, v7
    move-object/from16 v31, v14
    move/from16 v32, p4
    move/from16 v33, p5
    move/from16 v34, p6
    invoke-static/range {v27 .. v34}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->occlude(Ljava/lang/Object;Landroid/graphics/Canvas;Ljava/lang/Object;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFF)V

    .end local v12    # "spriteWidth":F
    .end local v13    # "spriteHeight":F
    goto :goto_b

    .line 1206
    :cond_13
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v8, 0xa6

    const/16 v12, 0xff

    const/16 v13, 0x58

    invoke-static {v13, v8, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1207
    const/high16 v5, 0x41000000    # 8.0f

    mul-float v5, v5, p6

    sub-float v5, v11, v5

    const/high16 v8, 0x40a00000    # 5.0f

    mul-float v8, v8, p6

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v5, v8, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1210
    .end local v7    # "bitmap":Landroid/graphics/Bitmap;
    .end local v10    # "centerX":F
    .end local v11    # "feetY":F
    :cond_14
    :goto_b
    move-object v5, v2

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1891
    .local v7, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_c
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_19

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .local v11, "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/4 v12, 0x0

    .line 1215
    .local v12, "$i$a$-forEach-FireRedTrackingView$drawSprites$2":I
    nop

    .line 1216
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getVisiblePickupEventsOnly()Z

    move-result v13

    if-eqz v13, :cond_15

    .line 1217
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getCategory()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v13

    sget-object v14, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->PICKUP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    if-ne v13, v14, :cond_15

    .line 1219
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getGraphicsId()I

    move-result v14

    invoke-virtual {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprite(I)Landroid/graphics/Bitmap;

    move-result-object v13

    if-nez v13, :cond_16

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v13

    goto :goto_d

    .line 1221
    :cond_15
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v13

    .line 1215
    :cond_16
    :goto_d
    nop

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v14

    const-string v15, "pokemon_dreamstone_mysteries"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :dreamstone_live_player_done

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v14

    if-eqz v14, :dreamstone_live_player_done

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    const/4 v15, 0x0

    invoke-virtual {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprite(I)Landroid/graphics/Bitmap;

    move-result-object v14

    if-eqz v14, :dreamstone_live_player_done

    move-object v13, v14

    :dreamstone_live_player_done
    move-object/from16 v12, p2
    invoke-static {v0, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->frame(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v13

    .line 1223
    .local v13, "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v14

    if-eqz v14, :cond_17

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v14

    goto :goto_e

    :cond_17
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v14

    .line 1224
    .local v14, "spriteX":I
    :goto_e
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v15

    if-eqz v15, :cond_18

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v15

    goto :goto_f

    :cond_18
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v15

    .line 1225
    .local v15, "spriteY":I
    :goto_f
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v12, "pokemon_hearth"

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :hearth_follower_coordinates_ready

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v3

    const/16 v12, 0xfe

    if-ne v3, v12, :hearth_follower_coordinates_ready

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v3

    if-ne v14, v3, :hearth_follower_coordinates_ready

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v3

    if-ne v15, v3, :hearth_follower_coordinates_ready

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

    if-eqz v3, :hearth_follower_coordinates_ready

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->lastPlayerFacingDirection()Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :hearth_follower_coordinates_ready

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v12, 0x1

    if-eq v3, v12, :hearth_follower_behind_south

    const/4 v12, 0x2

    if-eq v3, v12, :hearth_follower_behind_north

    const/4 v12, 0x3

    if-eq v3, v12, :hearth_follower_behind_west

    const/4 v12, 0x4

    if-eq v3, v12, :hearth_follower_behind_east

    goto :hearth_follower_coordinates_ready

    :hearth_follower_behind_south
    add-int/lit8 v15, v15, -0x1

    goto :hearth_follower_coordinates_ready

    :hearth_follower_behind_north
    add-int/lit8 v15, v15, 0x1

    goto :hearth_follower_coordinates_ready

    :hearth_follower_behind_west
    add-int/lit8 v14, v14, 0x1

    goto :hearth_follower_coordinates_ready

    :hearth_follower_behind_east
    add-int/lit8 v14, v14, -0x1

    :hearth_follower_coordinates_ready
    int-to-float v3, v14
    move-object/from16 v12, p2
    invoke-static {v0, v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->position(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/graphics/PointF;
    move-result-object v22
    move-object/from16 v12, v22
    if-eqz v12, :monomyth_legacy_sprite_x
    iget v3, v12, Landroid/graphics/PointF;->x:F
    goto :eclat_npc_x_ready
    :monomyth_legacy_sprite_x
    iget-boolean v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isEclat:Z
    if-nez v12, :eclat_npc_motion_enabled
    iget-boolean v12, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isTreJohto:Z
    if-eqz v12, :eclat_npc_x_ready
    :eclat_npc_motion_enabled
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z
    move-result v12
    if-nez v12, :eclat_npc_x_ready
    move-object/from16 v12, p2
    invoke-direct {v0, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatSpritePosition(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Landroid/graphics/PointF;
    move-result-object v22
    move-object/from16 v12, v22
    iget v3, v12, Landroid/graphics/PointF;->x:F
    :eclat_npc_x_ready
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z
    move-result v12
    if-eqz v12, :eclat_live_x_ready
    move-object/from16 v12, p2
    invoke-direct {v0, v14, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatDisplayX(ILcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)F
    move-result v3
    :eclat_live_x_ready

    add-float/2addr v3, v6

    mul-float/2addr v3, v9

    mul-float v3, v3, p6

    add-float v3, p4, v3

    .line 1226
    .local v3, "centerX":F
    int-to-float v6, v15
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z
    move-result v12
    if-eqz v12, :eclat_live_y_ready
    move-object/from16 v12, p2
    invoke-direct {v0, v15, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatDisplayY(ILcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)F
    move-result v6
    :eclat_live_y_ready
    move-object/from16 v12, v22
    if-eqz v12, :eclat_npc_y_ready
    iget v6, v12, Landroid/graphics/PointF;->y:F
    :eclat_npc_y_ready

    const/high16 v16, 0x3f800000    # 1.0f

    add-float v6, v6, v16

    mul-float/2addr v6, v9

    mul-float v6, v6, p6

    add-float v6, p5, v6

    .line 1227
    .local v6, "feetY":F
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    mul-float v9, v9, p6

    .line 1228
    .local v9, "spriteWidth":F
    move-object/from16 v21, v2

    .end local v2    # "sprites":Ljava/util/List;
    .local v21, "sprites":Ljava/util/List;
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, p6

    .line 1229
    .local v2, "spriteHeight":F
    nop

    .line 1230
    nop

    .line 1231
    nop

    .line 1232
    move/from16 v22, v4

    .end local v4    # "showPickups":Z
    .local v22, "showPickups":Z
    new-instance v4, Landroid/graphics/RectF;

    .line 1233
    const/high16 v20, 0x40000000    # 2.0f

    div-float v23, v9, v20

    move-object/from16 v24, v5

    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v24, "$this$forEach$iv":Ljava/lang/Iterable;
    sub-float v5, v3, v23

    .line 1234
    move/from16 v23, v7

    .end local v7    # "$i$f$forEach":I
    .local v23, "$i$f$forEach":I
    sub-float v7, v6, v2

    .line 1235
    div-float v25, v9, v20

    move/from16 v26, v2

    .end local v2    # "spriteHeight":F
    .local v26, "spriteHeight":F
    add-float v2, v3, v25

    .line 1236
    nop

    .line 1232
    invoke-direct {v4, v5, v7, v2, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1238
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    .line 1229
    const/4 v5, 0x0

    invoke-virtual {v1, v13, v5, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    move-object/from16 v27, p0
    move-object/from16 v28, p1
    move-object/from16 v29, v11
    move-object/from16 v30, v13
    move-object/from16 v31, v4
    move/from16 v32, p4
    move/from16 v33, p5
    move/from16 v34, p6
    invoke-static/range {v27 .. v34}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->occlude(Ljava/lang/Object;Landroid/graphics/Canvas;Ljava/lang/Object;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFF)V

    .line 1240
    nop

    .line 1891
    .end local v3    # "centerX":F
    .end local v6    # "feetY":F
    .end local v9    # "spriteWidth":F
    .end local v11    # "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v12    # "$i$a$-forEach-FireRedTrackingView$drawSprites$2":I
    .end local v13    # "bitmap":Landroid/graphics/Bitmap;
    .end local v14    # "spriteX":I
    .end local v15    # "spriteY":I
    .end local v26    # "spriteHeight":F
    move-object v3, v5

    move-object/from16 v2, v21

    move/from16 v4, v22

    move/from16 v7, v23

    move-object/from16 v5, v24

    const/high16 v6, 0x3f000000    # 0.5f

    const/high16 v9, 0x41800000    # 16.0f

    .end local v10    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_c

    .line 1892
    .end local v21    # "sprites":Ljava/util/List;
    .end local v22    # "showPickups":Z
    .end local v23    # "$i$f$forEach":I
    .end local v24    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v2, "sprites":Ljava/util/List;
    .restart local v4    # "showPickups":Z
    .restart local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v7    # "$i$f$forEach":I
    :cond_19
    nop

    .line 1241
    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEach":I
    return-void
.end method

.method private final inspectLazarusPartyRecord([B)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    .locals 28
    .param p1, "bytes"    # [B

    .line 897
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    array-length v2, v1

    const/16 v3, 0x64

    const/4 v4, 0x0

    if-ge v2, v3, :cond_0

    return-object v4

    .line 898
    :cond_0
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u32([BI)J

    move-result-wide v5

    .line 899
    .local v5, "personality":J
    const/4 v3, 0x4

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u32([BI)J

    move-result-wide v7

    .line 900
    .local v7, "trainerId":J
    const-wide/16 v9, 0x0

    cmp-long v11, v5, v9

    if-nez v11, :cond_1

    cmp-long v9, v7, v9

    if-nez v9, :cond_1

    return-object v4

    .line 901
    :cond_1
    const/16 v9, 0x1e

    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u16([BI)I

    move-result v9

    and-int/lit16 v9, v9, 0x4000

    const/4 v10, 0x1

    if-eqz v9, :cond_2

    move v9, v10

    goto :goto_0

    :cond_2
    move v9, v2

    .line 902
    .local v9, "modifier":Z
    :goto_0
    long-to-int v11, v7

    const v12, 0xffff

    and-int/2addr v11, v12

    long-to-int v13, v7

    const/16 v14, 0x10

    ushr-int/2addr v13, v14

    xor-int/2addr v11, v13

    .line 903
    long-to-int v13, v5

    and-int/2addr v13, v12

    .line 902
    xor-int/2addr v11, v13

    .line 903
    long-to-int v13, v5

    ushr-int/2addr v13, v14

    .line 902
    xor-int/2addr v11, v13

    .line 907
    .local v11, "shinyValue":I
    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->LAZARUS_FROAKIE_NAME:[B

    invoke-static {v13}, Lkotlin/collections/ArraysKt;->getIndices([B)Lkotlin/ranges/IntRange;

    move-result-object v13

    check-cast v13, Ljava/lang/Iterable;

    .local v13, "$this$all$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 1870
    .local v15, "$i$f$all":I
    instance-of v4, v13, Ljava/util/Collection;

    if-eqz v4, :cond_3

    move-object v4, v13

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    move v2, v10

    goto :goto_3

    .line 1871
    :cond_3
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_6

    move-object/from16 v16, v4

    check-cast v16, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v16 .. v16}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v16

    .local v16, "element$iv":I
    move/from16 v17, v16

    .local v17, "index":I
    const/16 v18, 0x0

    .line 908
    .local v18, "$i$a$-all-FireRedTrackingView$inspectLazarusPartyRecord$1":I
    add-int/lit8 v19, v17, 0x8

    aget-byte v12, v1, v19

    sget-object v19, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->LAZARUS_FROAKIE_NAME:[B

    aget-byte v2, v19, v17

    if-ne v12, v2, :cond_4

    move v2, v10

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    .line 1871
    .end local v17    # "index":I
    .end local v18    # "$i$a$-all-FireRedTrackingView$inspectLazarusPartyRecord$1":I
    :goto_2
    if-nez v2, :cond_5

    const/4 v2, 0x0

    goto :goto_3

    :cond_5
    const/4 v2, 0x0

    const v12, 0xffff

    goto :goto_1

    .line 1872
    .end local v16    # "element$iv":I
    :cond_6
    move v2, v10

    .line 907
    .end local v13    # "$this$all$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$all":I
    :goto_3
    const/16 v4, 0x290

    const/16 v12, 0x8

    if-eqz v2, :cond_8

    .line 911
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    if-ge v11, v12, :cond_7

    move/from16 v20, v10

    goto :goto_4

    :cond_7
    const/16 v20, 0x0

    :goto_4
    xor-int v3, v20, v9

    invoke-direct {v2, v4, v3}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;-><init>(IZ)V

    return-object v2

    .line 918
    :cond_8
    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u16([BI)I

    move-result v2

    .line 919
    .local v2, "directSpecies":I
    const/16 v13, 0x800

    if-gt v10, v2, :cond_9

    if-ge v2, v13, :cond_9

    move v14, v10

    goto :goto_5

    :cond_9
    const/4 v14, 0x0

    :goto_5
    if-eqz v14, :cond_b

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v14, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;

    move-result-object v14

    if-eqz v14, :cond_b

    .line 920
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    if-ge v11, v12, :cond_a

    move/from16 v20, v10

    goto :goto_6

    :cond_a
    const/16 v20, 0x0

    :goto_6
    xor-int v4, v20, v9

    invoke-direct {v3, v2, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;-><init>(IZ)V

    return-object v3

    .line 922
    :cond_b
    xor-long v14, v5, v7

    .line 923
    .local v14, "key":J
    sget-object v16, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->LAZARUS_SUBSTRUCTURE_ORDERS:[[I

    const/16 v13, 0x18

    move/from16 v18, v11

    .end local v11    # "shinyValue":I
    .local v18, "shinyValue":I
    int-to-long v10, v13

    rem-long v10, v5, v10

    long-to-int v10, v10

    aget-object v10, v16, v10

    .line 924
    .local v10, "order":[I
    const/16 v11, 0x30

    new-array v11, v11, [B

    .line 925
    .local v11, "decrypted":[B
    const/4 v13, 0x0

    .local v13, "physical":I
    :goto_7
    const/16 v12, 0x20

    if-ge v13, v3, :cond_e

    .line 926
    aget v21, v10, v13

    .line 927
    .local v21, "logical":I
    const/16 v22, 0x0

    move/from16 v4, v22

    .local v4, "word":I
    :goto_8
    const/4 v3, 0x3

    if-ge v4, v3, :cond_d

    .line 928
    mul-int/lit8 v3, v13, 0xc

    add-int/2addr v3, v12

    mul-int/lit8 v23, v4, 0x4

    add-int v3, v3, v23

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u32([BI)J

    move-result-wide v23

    xor-long v23, v23, v14

    .line 929
    .local v23, "value":J
    mul-int/lit8 v3, v21, 0xc

    mul-int/lit8 v25, v4, 0x4

    add-int v3, v3, v25

    .line 930
    .local v3, "target":I
    const/16 v25, 0x0

    move/from16 v12, v25

    .local v12, "byte":I
    :goto_9
    move/from16 v25, v2

    const/4 v2, 0x4

    .end local v2    # "directSpecies":I
    .local v25, "directSpecies":I
    if-ge v12, v2, :cond_c

    add-int v22, v3, v12

    mul-int/lit8 v26, v12, 0x8

    move/from16 v27, v3

    .end local v3    # "target":I
    .local v27, "target":I
    ushr-long v2, v23, v26

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, v11, v22

    add-int/lit8 v12, v12, 0x1

    move/from16 v2, v25

    move/from16 v3, v27

    goto :goto_9

    .end local v27    # "target":I
    .restart local v3    # "target":I
    :cond_c
    move/from16 v27, v3

    .line 927
    .end local v3    # "target":I
    .end local v12    # "byte":I
    .end local v23    # "value":J
    add-int/lit8 v4, v4, 0x1

    move/from16 v2, v25

    const/4 v3, 0x4

    const/16 v12, 0x20

    goto :goto_8

    .end local v25    # "directSpecies":I
    .restart local v2    # "directSpecies":I
    :cond_d
    move/from16 v25, v2

    .line 925
    .end local v2    # "directSpecies":I
    .end local v4    # "word":I
    .end local v21    # "logical":I
    .restart local v25    # "directSpecies":I
    add-int/lit8 v13, v13, 0x1

    const/4 v3, 0x4

    const/16 v4, 0x290

    const/16 v12, 0x8

    goto :goto_7

    .end local v25    # "directSpecies":I
    .restart local v2    # "directSpecies":I
    :cond_e
    move/from16 v25, v2

    .line 933
    .end local v2    # "directSpecies":I
    .end local v13    # "physical":I
    .restart local v25    # "directSpecies":I
    const/4 v2, 0x0

    .line 934
    .local v2, "checksum":I
    array-length v3, v11

    add-int/lit8 v3, v3, -0x1

    const/4 v4, 0x0

    .local v4, "offset":I
    const/4 v12, 0x2

    const/4 v13, 0x0

    invoke-static {v13, v3, v12}, Lkotlin/internal/ProgressionUtilKt;->getProgressionLastElement(III)I

    move-result v3

    if-gt v4, v3, :cond_f

    :goto_a
    invoke-static {v11, v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u16([BI)I

    move-result v12

    add-int/2addr v12, v2

    const v13, 0xffff

    and-int v2, v12, v13

    if-eq v4, v3, :cond_f

    add-int/lit8 v4, v4, 0x2

    goto :goto_a

    .line 935
    .end local v4    # "offset":I
    :cond_f
    const/4 v13, 0x0

    invoke-static {v11, v13}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u16([BI)I

    move-result v3

    and-int/lit16 v3, v3, 0x7ff

    .line 936
    .local v3, "encryptedSpecies":I
    const/16 v4, 0x290

    if-ne v3, v4, :cond_11

    .line 937
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    move/from16 v12, v18

    const/16 v13, 0x8

    .end local v18    # "shinyValue":I
    .local v12, "shinyValue":I
    if-ge v12, v13, :cond_10

    const/16 v19, 0x1

    goto :goto_b

    :cond_10
    const/16 v19, 0x0

    :goto_b
    xor-int v13, v19, v9

    invoke-direct {v4, v3, v13}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;-><init>(IZ)V

    return-object v4

    .line 939
    .end local v12    # "shinyValue":I
    .restart local v18    # "shinyValue":I
    :cond_11
    move/from16 v12, v18

    .end local v18    # "shinyValue":I
    .restart local v12    # "shinyValue":I
    const/16 v4, 0x1c

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u16([BI)I

    move-result v4

    if-ne v2, v4, :cond_14

    .line 940
    move v4, v3

    .line 941
    .local v4, "species":I
    if-eqz v4, :cond_13

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v13, v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;

    move-result-object v13

    if-eqz v13, :cond_13

    .line 942
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    move/from16 v18, v2

    const/16 v2, 0x8

    .end local v2    # "checksum":I
    .local v18, "checksum":I
    if-ge v12, v2, :cond_12

    const/4 v2, 0x1

    goto :goto_c

    :cond_12
    const/4 v2, 0x0

    :goto_c
    xor-int/2addr v2, v9

    invoke-direct {v13, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;-><init>(IZ)V

    return-object v13

    .line 941
    .end local v18    # "checksum":I
    .restart local v2    # "checksum":I
    :cond_13
    move/from16 v18, v2

    .end local v2    # "checksum":I
    .restart local v18    # "checksum":I
    goto :goto_d

    .line 939
    .end local v4    # "species":I
    .end local v18    # "checksum":I
    .restart local v2    # "checksum":I
    :cond_14
    move/from16 v18, v2

    .line 947
    .end local v2    # "checksum":I
    .restart local v18    # "checksum":I
    :goto_d
    const/16 v2, 0x20

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u16([BI)I

    move-result v2

    .line 948
    .local v2, "compressedSpecies":I
    const/4 v13, 0x1

    if-gt v13, v2, :cond_15

    const/16 v4, 0x800

    if-ge v2, v4, :cond_15

    move v4, v13

    goto :goto_e

    :cond_15
    const/4 v4, 0x0

    :goto_e
    if-eqz v4, :cond_17

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v4, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;

    move-result-object v4

    if-eqz v4, :cond_17

    .line 949
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    const/16 v13, 0x8

    if-ge v12, v13, :cond_16

    const/16 v19, 0x1

    goto :goto_f

    :cond_16
    const/16 v19, 0x0

    :goto_f
    xor-int v13, v19, v9

    invoke-direct {v4, v2, v13}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;-><init>(IZ)V

    return-object v4

    .line 951
    :cond_17
    const/4 v4, 0x0

    return-object v4
.end method

.method private final isCaught(ILcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;)Z
    .locals 4
    .param p1, "speciesId"    # I
    .param p2, "species"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;

    .line 1791
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->caughtSnapshot:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1792
    .local v0, "snapshot":Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    :cond_0
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->getUsesNationalNumbers()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->getValues()Ljava/util/Set;

    move-result-object v1

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;->getNationalDex()I

    move-result v2

    goto :goto_0

    :cond_1
    move v2, p1

    :goto_0
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 1793
    :cond_2
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->getValues()Ljava/util/Set;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->getValues()Ljava/util/Set;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v3, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->caughtSpeciesId(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    :cond_3
    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method private final isLocationInsideMap(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Landroid/graphics/Bitmap;)Z
    .locals 4
    .param p1, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .param p2, "map"    # Landroid/graphics/Bitmap;

    .line 1075
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_4

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-lez v0, :cond_4

    .line 1076
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    rem-int/lit8 v0, v0, 0x10

    if-nez v0, :cond_4

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    rem-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_0

    goto :goto_3

    .line 1078
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x10

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v2

    const/4 v3, 0x1

    if-ltz v2, :cond_1

    if-ge v2, v0, :cond_1

    move v0, v3

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    if-eqz v0, :cond_3

    .line 1079
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x10

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v2

    if-ltz v2, :cond_2

    if-ge v2, v0, :cond_2

    move v0, v3

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    if-eqz v0, :cond_3

    move v1, v3

    goto :goto_2

    :cond_3
    nop

    .line 1078
    :goto_2
    return v1

    .line 1077
    :cond_4
    :goto_3
    return v1
.end method

.method private final isUsablePlayerFrame(Landroid/graphics/Bitmap;)Z
    .locals 16
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;

    .line 1753
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getRejectNearlyBlackPlayerFrames()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    return v2

    .line 1754
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    mul-int/2addr v1, v3

    new-array v1, v1, [I

    .line 1755
    .local v1, "pixels":[I
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v3, p1

    move-object v4, v1

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 1756
    move-object v3, v1

    .local v3, "$this$filter$iv":[I
    const/4 v4, 0x0

    .line 1940
    .local v4, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v3

    .local v6, "$this$filterTo$iv$iv":[I
    const/4 v7, 0x0

    .line 1941
    .local v7, "$i$f$filterTo":I
    array-length v8, v6

    const/4 v9, 0x0

    move v10, v9

    :goto_0
    const/16 v11, 0x18

    if-ge v10, v8, :cond_3

    aget v12, v6, v10

    .local v12, "element$iv$iv":I
    move v13, v12

    .local v13, "it":I
    const/4 v14, 0x0

    .line 1756
    .local v14, "$i$a$-filter-FireRedTrackingView$isUsablePlayerFrame$visible$1":I
    invoke-static {v13}, Landroid/graphics/Color;->alpha(I)I

    move-result v15

    if-le v15, v11, :cond_1

    move v11, v2

    goto :goto_1

    :cond_1
    move v11, v9

    .line 1941
    .end local v13    # "it":I
    .end local v14    # "$i$a$-filter-FireRedTrackingView$isUsablePlayerFrame$visible$1":I
    :goto_1
    if-eqz v11, :cond_2

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v5, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .end local v12    # "element$iv$iv":I
    :cond_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 1942
    :cond_3
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterTo$iv$iv":[I
    .end local v7    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 1940
    nop

    .line 1756
    .end local v3    # "$this$filter$iv":[I
    .end local v4    # "$i$f$filter":I
    move-object v3, v5

    .line 1757
    .local v3, "visible":Ljava/util/List;
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0xc

    if-ge v4, v5, :cond_4

    return v9

    .line 1758
    :cond_4
    move-object v4, v3

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1943
    .local v5, "$i$f$count":I
    instance-of v6, v4, Ljava/util/Collection;

    if-eqz v6, :cond_5

    move-object v6, v4

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_5

    move v6, v9

    goto :goto_4

    .line 1944
    :cond_5
    const/4 v6, 0x0

    .line 1945
    .local v6, "count$iv":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_6
    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v10, v8

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    .local v10, "it":I
    const/4 v12, 0x0

    .line 1759
    .local v12, "$i$a$-count-FireRedTrackingView$isUsablePlayerFrame$nearBlack$1":I
    invoke-static {v10}, Landroid/graphics/Color;->red(I)I

    move-result v13

    if-gt v13, v11, :cond_7

    invoke-static {v10}, Landroid/graphics/Color;->green(I)I

    move-result v13

    if-gt v13, v11, :cond_7

    invoke-static {v10}, Landroid/graphics/Color;->blue(I)I

    move-result v13

    if-gt v13, v11, :cond_7

    move v10, v2

    goto :goto_3

    :cond_7
    move v10, v9

    .line 1945
    .end local v10    # "it":I
    .end local v12    # "$i$a$-count-FireRedTrackingView$isUsablePlayerFrame$nearBlack$1":I
    :goto_3
    if-eqz v10, :cond_6

    add-int/lit8 v6, v6, 0x1

    if-gez v6, :cond_6

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_2

    .line 1946
    .end local v8    # "element$iv":Ljava/lang/Object;
    :cond_8
    nop

    .line 1758
    .end local v4    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$count":I
    .end local v6    # "count$iv":I
    :goto_4
    move v4, v6

    .line 1761
    .local v4, "nearBlack":I
    mul-int/lit8 v5, v4, 0x5

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    mul-int/lit8 v6, v6, 0x4

    if-ge v5, v6, :cond_9

    goto :goto_5

    :cond_9
    move v2, v9

    :goto_5
    return v2
.end method

.method private final loadMap(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Z
    .locals 18
    .param p1, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 955
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapRelativePath(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Ljava/lang/String;

    move-result-object v3

    .line 956
    .local v3, "relative":Ljava/lang/String;
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v5

    invoke-virtual {v0, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->objectLayer(II)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;

    move-result-object v4

    .line 957
    .local v4, "objectLayer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 958
    .local v5, "loadedMap":Landroid/graphics/Bitmap;
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->loadedMapPath:Ljava/lang/String;

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    if-eqz v0, :cond_2

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;->getPath()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v8

    :goto_0
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->loadedObjectLayerPath:Ljava/lang/String;

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz v5, :cond_2

    .line 959
    invoke-direct {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isLocationInsideMap(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Landroid/graphics/Bitmap;)Z

    move-result v0

    if-nez v0, :cond_1

    return v7

    .line 960
    :cond_1
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v7

    .line 1849
    const/4 v0, 0x0

    .line 960
    .local v0, "$i$a$-synchronized-FireRedTrackingView$loadMap$1":I
    :try_start_0
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .end local v0    # "$i$a$-synchronized-FireRedTrackingView$loadMap$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v7

    .line 961
    return v6

    .line 960
    :catchall_0
    move-exception v0

    monitor-exit v7

    throw v0

    .line 963
    :cond_2
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    move-object v9, v0

    .local v9, "$this$loadMap_u24lambda_u2462":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    const/4 v10, 0x0

    .line 969
    .local v10, "$i$a$-runCatching-FireRedTrackingView$loadMap$nextMap$1":I
    nop

    .line 964
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    .line 965
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getContext()Landroid/content/Context;

    move-result-object v11

    const-string v12, "getContext(...)"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 966
    iget-object v12, v9, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 967
    nop

    .line 968
    iget-object v13, v9, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "games/"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "/"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 964
    invoke-virtual {v0, v11, v12, v3, v13}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 969
    if-eqz v0, :cond_3

    .line 964
    move-object v11, v0

    check-cast v11, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 969
    :try_start_2
    move-object v0, v11

    check-cast v0, Ljava/io/InputStream;

    .line 1849
    .local v0, "p0":Ljava/io/InputStream;
    const/4 v12, 0x0

    .local v12, "$i$a$-use-FireRedTrackingView$loadMap$nextMap$1$1":I
    const/4 v13, 0x0

    .line 969
    .local v13, "$i$f$loadMap$lambda$62$stub_for_inlining$61":I
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v14
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .end local v0    # "p0":Ljava/io/InputStream;
    .end local v12    # "$i$a$-use-FireRedTrackingView$loadMap$nextMap$1$1":I
    .end local v13    # "$i$f$loadMap$lambda$62$stub_for_inlining$61":I
    :try_start_3
    invoke-static {v11, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v12, v0

    .end local v3    # "relative":Ljava/lang/String;
    .end local v4    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .end local v5    # "loadedMap":Landroid/graphics/Bitmap;
    .end local v9    # "$this$loadMap_u24lambda_u2462":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .end local v10    # "$i$a$-runCatching-FireRedTrackingView$loadMap$nextMap$1":I
    .end local p1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :try_start_4
    throw v12
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .restart local v3    # "relative":Ljava/lang/String;
    .restart local v4    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .restart local v5    # "loadedMap":Landroid/graphics/Bitmap;
    .restart local v9    # "$this$loadMap_u24lambda_u2462":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .restart local v10    # "$i$a$-runCatching-FireRedTrackingView$loadMap$nextMap$1":I
    .restart local p1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :catchall_2
    move-exception v0

    move-object v13, v0

    :try_start_5
    invoke-static {v11, v12}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v3    # "relative":Ljava/lang/String;
    .end local v4    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .end local v5    # "loadedMap":Landroid/graphics/Bitmap;
    .end local p1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    throw v13

    .restart local v3    # "relative":Ljava/lang/String;
    .restart local v4    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .restart local v5    # "loadedMap":Landroid/graphics/Bitmap;
    .restart local p1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :cond_3
    move-object v14, v8

    .line 963
    .end local v9    # "$this$loadMap_u24lambda_u2462":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .end local v10    # "$i$a$-runCatching-FireRedTrackingView$loadMap$nextMap$1":I
    :goto_1
    invoke-static {v14}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 970
    :goto_2
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    move-object v0, v8

    :cond_4
    check-cast v0, Landroid/graphics/Bitmap;

    .line 963
    if-nez v0, :cond_5

    .line 970
    return v7

    .line 963
    :cond_5
    move-object v9, v0

    .line 971
    .local v9, "nextMap":Landroid/graphics/Bitmap;
    invoke-direct {v1, v2, v9}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isLocationInsideMap(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Landroid/graphics/Bitmap;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 975
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    .line 976
    return v7

    .line 978
    :cond_6
    if-eqz v4, :cond_9

    move-object v10, v4

    .local v10, "layer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    const/4 v11, 0x0

    .line 979
    .local v11, "$i$a$-let-FireRedTrackingView$loadMap$nextObjectLayer$1":I
    :try_start_6
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    move-object v12, v0

    .local v12, "$this$loadMap_u24lambda_u2465_u24lambda_u2464":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    const/4 v13, 0x0

    .line 985
    .local v13, "$i$a$-runCatching-FireRedTrackingView$loadMap$nextObjectLayer$1$1":I
    nop

    .line 980
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    .line 981
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getContext()Landroid/content/Context;

    move-result-object v14

    const-string v15, "getContext(...)"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 982
    iget-object v15, v12, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 983
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;->getPath()Ljava/lang/String;

    move-result-object v7

    .line 984
    iget-object v6, v12, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;->getPath()Ljava/lang/String;

    move-result-object v8
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_8

    move-object/from16 v16, v5

    .end local v5    # "loadedMap":Landroid/graphics/Bitmap;
    .local v16, "loadedMap":Landroid/graphics/Bitmap;
    :try_start_7
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    move-object/from16 v17, v10

    .end local v10    # "layer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .local v17, "layer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    :try_start_8
    const-string v10, "games/"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 980
    invoke-virtual {v0, v14, v15, v7, v5}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 985
    if-eqz v0, :cond_7

    .line 980
    move-object v5, v0

    check-cast v5, Ljava/io/Closeable;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    .line 985
    :try_start_9
    move-object v0, v5

    check-cast v0, Ljava/io/InputStream;

    .line 1849
    .restart local v0    # "p0":Ljava/io/InputStream;
    const/4 v6, 0x0

    .local v6, "$i$a$-use-FireRedTrackingView$loadMap$nextObjectLayer$1$1$1":I
    const/4 v7, 0x0

    .line 985
    .local v7, "$i$f$loadMap$lambda$65$lambda$64$stub_for_inlining$63":I
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v8
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .end local v0    # "p0":Ljava/io/InputStream;
    .end local v6    # "$i$a$-use-FireRedTrackingView$loadMap$nextObjectLayer$1$1$1":I
    .end local v7    # "$i$f$loadMap$lambda$65$lambda$64$stub_for_inlining$63":I
    const/4 v6, 0x0

    :try_start_a
    invoke-static {v5, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    goto :goto_3

    :catchall_4
    move-exception v0

    move-object v6, v0

    .end local v3    # "relative":Ljava/lang/String;
    .end local v4    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .end local v9    # "nextMap":Landroid/graphics/Bitmap;
    .end local v11    # "$i$a$-let-FireRedTrackingView$loadMap$nextObjectLayer$1":I
    .end local v12    # "$this$loadMap_u24lambda_u2465_u24lambda_u2464":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .end local v13    # "$i$a$-runCatching-FireRedTrackingView$loadMap$nextObjectLayer$1$1":I
    .end local v16    # "loadedMap":Landroid/graphics/Bitmap;
    .end local v17    # "layer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .end local p1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :try_start_b
    throw v6
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .restart local v3    # "relative":Ljava/lang/String;
    .restart local v4    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .restart local v9    # "nextMap":Landroid/graphics/Bitmap;
    .restart local v11    # "$i$a$-let-FireRedTrackingView$loadMap$nextObjectLayer$1":I
    .restart local v12    # "$this$loadMap_u24lambda_u2465_u24lambda_u2464":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .restart local v13    # "$i$a$-runCatching-FireRedTrackingView$loadMap$nextObjectLayer$1$1":I
    .restart local v16    # "loadedMap":Landroid/graphics/Bitmap;
    .restart local v17    # "layer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .restart local p1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :catchall_5
    move-exception v0

    move-object v7, v0

    :try_start_c
    invoke-static {v5, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v3    # "relative":Ljava/lang/String;
    .end local v4    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .end local v9    # "nextMap":Landroid/graphics/Bitmap;
    .end local v11    # "$i$a$-let-FireRedTrackingView$loadMap$nextObjectLayer$1":I
    .end local v16    # "loadedMap":Landroid/graphics/Bitmap;
    .end local v17    # "layer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .end local p1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    throw v7

    .restart local v3    # "relative":Ljava/lang/String;
    .restart local v4    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .restart local v9    # "nextMap":Landroid/graphics/Bitmap;
    .restart local v11    # "$i$a$-let-FireRedTrackingView$loadMap$nextObjectLayer$1":I
    .restart local v16    # "loadedMap":Landroid/graphics/Bitmap;
    .restart local v17    # "layer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .restart local p1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :cond_7
    const/4 v8, 0x0

    .line 979
    .end local v12    # "$this$loadMap_u24lambda_u2465_u24lambda_u2464":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .end local v13    # "$i$a$-runCatching-FireRedTrackingView$loadMap$nextObjectLayer$1$1":I
    :goto_3
    invoke-static {v8}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    goto :goto_5

    :catchall_6
    move-exception v0

    goto :goto_4

    .end local v17    # "layer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .restart local v10    # "layer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    :catchall_7
    move-exception v0

    move-object/from16 v17, v10

    .end local v10    # "layer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .restart local v17    # "layer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    goto :goto_4

    .end local v16    # "loadedMap":Landroid/graphics/Bitmap;
    .end local v17    # "layer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .restart local v5    # "loadedMap":Landroid/graphics/Bitmap;
    .restart local v10    # "layer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    :catchall_8
    move-exception v0

    move-object/from16 v16, v5

    move-object/from16 v17, v10

    .end local v5    # "loadedMap":Landroid/graphics/Bitmap;
    .end local v10    # "layer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .restart local v16    # "loadedMap":Landroid/graphics/Bitmap;
    .restart local v17    # "layer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    :goto_4
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 986
    :goto_5
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    const/4 v0, 0x0

    :cond_8
    check-cast v0, Landroid/graphics/Bitmap;

    .line 978
    .end local v11    # "$i$a$-let-FireRedTrackingView$loadMap$nextObjectLayer$1":I
    .end local v17    # "layer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    goto :goto_6

    .end local v16    # "loadedMap":Landroid/graphics/Bitmap;
    .restart local v5    # "loadedMap":Landroid/graphics/Bitmap;
    :cond_9
    move-object/from16 v16, v5

    .end local v5    # "loadedMap":Landroid/graphics/Bitmap;
    .restart local v16    # "loadedMap":Landroid/graphics/Bitmap;
    const/4 v0, 0x0

    :goto_6
    move-object v5, v0

    .line 988
    .local v5, "nextObjectLayer":Landroid/graphics/Bitmap;
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getUseLiveBackgroundPalettes()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 989
    const/16 v0, 0x2f

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static {v3, v0, v7, v6, v7}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v6, ".png"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v0, v6}, Lkotlin/text/StringsKt;->removeSuffix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "palette_refs/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ".pal8"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 997
    .local v6, "palettePath":Ljava/lang/String;
    nop

    .line 990
    :try_start_d
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    move-object v7, v0

    .local v7, "$this$loadMap_u24lambda_u2467":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    const/4 v8, 0x0

    .line 996
    .local v8, "$i$a$-runCatching-FireRedTrackingView$loadMap$nextPaletteRefs$1":I
    nop

    .line 991
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    .line 992
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getContext()Landroid/content/Context;

    move-result-object v10

    const-string v11, "getContext(...)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 993
    iget-object v11, v7, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 994
    nop

    .line 995
    iget-object v12, v7, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "games/"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 991
    invoke-virtual {v0, v10, v11, v6, v12}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 996
    if-eqz v0, :cond_a

    .line 991
    move-object v10, v0

    check-cast v10, Ljava/io/Closeable;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_b

    .line 996
    :try_start_e
    move-object v0, v10

    check-cast v0, Ljava/io/InputStream;

    .line 1849
    .local v0, "it":Ljava/io/InputStream;
    const/4 v11, 0x0

    .line 996
    .local v11, "$i$a$-use-FireRedTrackingView$loadMap$nextPaletteRefs$1$1":I
    invoke-static {v0}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v12
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    .end local v0    # "it":Ljava/io/InputStream;
    .end local v11    # "$i$a$-use-FireRedTrackingView$loadMap$nextPaletteRefs$1$1":I
    const/4 v11, 0x0

    :try_start_f
    invoke-static {v10, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_b

    goto :goto_7

    :catchall_9
    move-exception v0

    move-object v11, v0

    .end local v3    # "relative":Ljava/lang/String;
    .end local v4    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .end local v5    # "nextObjectLayer":Landroid/graphics/Bitmap;
    .end local v6    # "palettePath":Ljava/lang/String;
    .end local v7    # "$this$loadMap_u24lambda_u2467":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .end local v8    # "$i$a$-runCatching-FireRedTrackingView$loadMap$nextPaletteRefs$1":I
    .end local v9    # "nextMap":Landroid/graphics/Bitmap;
    .end local v16    # "loadedMap":Landroid/graphics/Bitmap;
    .end local p1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :try_start_10
    throw v11
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_a

    .restart local v3    # "relative":Ljava/lang/String;
    .restart local v4    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .restart local v5    # "nextObjectLayer":Landroid/graphics/Bitmap;
    .restart local v6    # "palettePath":Ljava/lang/String;
    .restart local v7    # "$this$loadMap_u24lambda_u2467":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .restart local v8    # "$i$a$-runCatching-FireRedTrackingView$loadMap$nextPaletteRefs$1":I
    .restart local v9    # "nextMap":Landroid/graphics/Bitmap;
    .restart local v16    # "loadedMap":Landroid/graphics/Bitmap;
    .restart local p1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :catchall_a
    move-exception v0

    move-object v12, v0

    :try_start_11
    invoke-static {v10, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v3    # "relative":Ljava/lang/String;
    .end local v4    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .end local v5    # "nextObjectLayer":Landroid/graphics/Bitmap;
    .end local v6    # "palettePath":Ljava/lang/String;
    .end local v9    # "nextMap":Landroid/graphics/Bitmap;
    .end local v16    # "loadedMap":Landroid/graphics/Bitmap;
    .end local p1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    throw v12

    .restart local v3    # "relative":Ljava/lang/String;
    .restart local v4    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .restart local v5    # "nextObjectLayer":Landroid/graphics/Bitmap;
    .restart local v6    # "palettePath":Ljava/lang/String;
    .restart local v9    # "nextMap":Landroid/graphics/Bitmap;
    .restart local v16    # "loadedMap":Landroid/graphics/Bitmap;
    .restart local p1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :cond_a
    const/4 v12, 0x0

    .line 990
    .end local v7    # "$this$loadMap_u24lambda_u2467":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .end local v8    # "$i$a$-runCatching-FireRedTrackingView$loadMap$nextPaletteRefs$1":I
    :goto_7
    invoke-static {v12}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_b

    goto :goto_8

    :catchall_b
    move-exception v0

    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 997
    :goto_8
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    const/4 v0, 0x0

    :cond_b
    check-cast v0, [B

    if-eqz v0, :cond_e

    .line 990
    nop

    .line 997
    move-object v7, v0

    .line 1849
    .local v7, "it":[B
    const/4 v8, 0x0

    .line 997
    .local v8, "$i$a$-takeIf-FireRedTrackingView$loadMap$nextPaletteRefs$2":I
    array-length v10, v7

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    mul-int/2addr v11, v12

    if-ne v10, v11, :cond_c

    const/4 v7, 0x1

    goto :goto_9

    :cond_c
    const/4 v7, 0x0

    .end local v7    # "it":[B
    .end local v8    # "$i$a$-takeIf-FireRedTrackingView$loadMap$nextPaletteRefs$2":I
    :goto_9
    if-eqz v7, :cond_d

    goto :goto_a

    :cond_d
    const/4 v0, 0x0

    goto :goto_a

    :cond_e
    const/4 v0, 0x0

    .end local v6    # "palettePath":Ljava/lang/String;
    goto :goto_a

    .line 998
    :cond_f
    const/4 v0, 0x0

    .line 988
    :goto_a
    move-object v6, v0

    .line 999
    .local v6, "nextPaletteRefs":[B
    const/4 v0, 0x0

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPanX:F

    .line 1000
    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPanY:F

    .line 1001
    const/4 v7, 0x0

    iput-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 1002
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v7

    const/4 v0, 0x0

    .line 1003
    .local v0, "$i$a$-synchronized-FireRedTrackingView$loadMap$2":I
    :try_start_12
    iput-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 1004
    iput-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPaletteRefs:[B

    .line 1005
    const/4 v8, 0x0

    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->liveMapPaletteSignature:Ljava/lang/Integer;

    .line 1006
    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->objectLayerBitmap:Landroid/graphics/Bitmap;

    .line 1007
    if-eqz v4, :cond_10

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;->getLeft()I

    move-result v10

    goto :goto_b

    :cond_10
    const/4 v10, 0x0

    :goto_b
    iput v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->objectLayerLeft:I

    .line 1008
    if-eqz v4, :cond_11

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;->getTop()I

    move-result v10

    goto :goto_c

    :cond_11
    const/4 v10, 0x0

    :goto_c
    iput v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->objectLayerTop:I

    .line 1009
    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->loadedMapPath:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->prepare(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1010
    if-eqz v4, :cond_12

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;->getPath()Ljava/lang/String;

    move-result-object v8

    :cond_12
    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->loadedObjectLayerPath:Ljava/lang/String;

    .line 1011
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v8

    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;

    .line 1012
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 1013
    nop

    .end local v0    # "$i$a$-synchronized-FireRedTrackingView$loadMap$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_c

    .line 1002
    monitor-exit v7

    .line 1014
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->defaultMapZoom()F

    move-result v0

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapZoom:F

    .line 1015
    const/4 v7, 0x1

    return v7

    .line 1002
    :catchall_c
    move-exception v0

    monitor-exit v7

    throw v0
.end method

.method private final mapRelativePath(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Ljava/lang/String;
    .locals 5
    .param p1, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 1068
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapLayoutId()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getMapLayoutAliases()Ljava/util/Map;

    move-result-object v1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 1849
    .local v0, "p0":I
    const/4 v2, 0x0

    .local v2, "$i$f$mapRelativePath$stub_for_inlining$73":I
    const/4 v3, 0x0

    .line 1068
    .local v3, "$i$a$-let-FireRedTrackingView$mapRelativePath$aliased$1":I
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/Pair;

    .end local v0    # "p0":I
    .end local v2    # "$i$f$mapRelativePath$stub_for_inlining$73":I
    .end local v3    # "$i$a$-let-FireRedTrackingView$mapRelativePath$aliased$1":I
    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    move-object v0, v1

    .line 1069
    .local v0, "aliased":Lkotlin/Pair;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v1

    .line 1070
    .local v1, "group":I
    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    goto :goto_2

    :cond_2
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v2

    .line 1071
    .local v2, "number":I
    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "maps/map_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".png"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private final mapViewMode()Ljava/lang/String;
    .locals 5

    .line 1671
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "map_view_mode"

    invoke-virtual {v0, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->gameText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1672
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 1673
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1674
    nop

    .line 1675
    nop

    .line 1672
    const-string v2, "full"

    invoke-virtual {v0, v1, v4, v2}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1676
    :cond_0
    return-object v0
.end method

.method private final mariomonStaticGraphicsId(I)I
    .locals 0
    .param p1, "graphicsId"    # I

    .line 1812
    return p1
.end method

.method private final minimumMapZoom()F
    .locals 1

    .line 1666
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method private final pollDetails()V
    .locals 27

    .line 469
    move-object/from16 v1, p0
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->refresh(Ljava/lang/Object;)V

    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollNumber:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollNumber:J

    # In TRE, the last overworld coordinates and scene sprites remain in RAM
    # during battle. Read its explicit gMain-gated BattleMon state before any
    # slower field polling can classify those stale bytes as a transition.
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v0

    const-string v2, "pokemon_team_rocket_edition_dragonsden"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :tre_battle_fast_done

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    if-eqz v0, :tre_battle_fast_done

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->read()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :tre_battle_fast_done

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :tre_battle_fast_done

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->gameplayStarted:Z

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->overworldPlayerDetected:Z

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleVisualMisses:I

    const-string v2, "Live"

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->message:Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->postInvalidate()V

    return-void

    :tre_battle_fast_done
    .line 474
    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollNumber:J

    const-wide/16 v4, 0x19
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isEclat:Z
    if-eqz v0, :eclat_party_interval_ready
    const-wide/16 v4, 0x5e
    :eclat_party_interval_ready

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->isGame(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :monomyth_party_interval_ready
    const-wide/16 v4, 0x1
    :monomyth_party_interval_ready

    rem-long/2addr v2, v4

    const-wide/16 v6, 0x0

    cmp-long v0, v2, v6

    const/4 v2, 0x0

    if-nez v0, :cond_5

    .line 475
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->shinyStarterPoller:Lkotlin/jvm/functions/Function1;

    if-eqz v0, :cond_0

    .line 476
    sget-object v3, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 477
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getContext()Landroid/content/Context;

    move-result-object v8

    const-string v9, "getContext(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 478
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v9

    .line 479
    const-string v10, "force_shiny_starter"

    .line 480
    nop

    # TRE's shiny-starter option defaults on; a saved setting takes precedence.
    const-string v11, "pokemon_team_rocket_edition_dragonsden"
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2

    .line 476
    invoke-virtual {v3, v8, v9, v10, v2}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->gameBoolean(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    const/4 v2, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 475
    invoke-interface {v0, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 483
    :cond_0
    nop

    .line 484
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v0

    const-string v3, "pokemon_lazarus"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->readLazarusPartyOrNull()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 485
    :cond_1
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySaveCountOffset()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySaveOffset()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 486
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->readSaveBackedPartyOrNull()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 487
    :cond_2
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->partyReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->readPartyOrNull()Ljava/util/List;

    move-result-object v0

    .line 483
    :goto_0
    nop

    .line 489
    .local v0, "currentParty":Ljava/util/List;
    if-eqz v0, :cond_3

    move-object v3, v0

    .line 1849
    .local v3, "it":Ljava/util/List;
    const/4 v8, 0x0

    .line 489
    .local v8, "$i$a$-let-FireRedTrackingView$pollDetails$1":I
    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->party:Ljava/util/List;

    .end local v3    # "it":Ljava/util/List;
    .end local v8    # "$i$a$-let-FireRedTrackingView$pollDetails$1":I
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 490
    :cond_3
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->badgeReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->readOrNull()[Z

    move-result-object v3

    if-eqz v3, :cond_4

    .line 1849
    .local v3, "it":[Z
    const/4 v8, 0x0

    .line 490
    .local v8, "$i$a$-let-FireRedTrackingView$pollDetails$2":I
    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->badges:[Z

    .end local v3    # "it":[Z
    .end local v8    # "$i$a$-let-FireRedTrackingView$pollDetails$2":I
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 491
    :cond_4
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->caughtReader:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->read()Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 1849
    .local v3, "it":Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    const/4 v8, 0x0

    .line 491
    .local v8, "$i$a$-let-FireRedTrackingView$pollDetails$3":I
    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->caughtSnapshot:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    .end local v3    # "it":Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    .end local v8    # "$i$a$-let-FireRedTrackingView$pollDetails$3":I
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 493
    .end local v0    # "currentParty":Ljava/util/List;
    :cond_5
    iget-wide v8, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollNumber:J

    const-wide/16 v10, 0x4

    rem-long/2addr v8, v10

    cmp-long v0, v8, v6

    const/4 v3, 0x0

    const/4 v8, 0x1

    if-eqz v0, :cond_6

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_19

    .line 494
    :cond_6
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->read()Ljava/util/List;

    move-result-object v0

    goto :goto_1

    :cond_7
    move-object v0, v3

    :goto_1
    if-nez v0, :cond_8

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 495
    .local v0, "opponents":Ljava/util/List;
    :cond_8
    # Use TRE's gMain-gated battle reader for battle state. Commit the
    # opponent before stale overworld location/OAM identity can mark the
    # poll as a transition and clear it later in this method.
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v9

    const-string v12, "pokemon_team_rocket_edition_dragonsden"

    invoke-static {v9, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :tre_battle_authority_done

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-nez v9, :tre_battle_authority_inactive

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    iput-boolean v8, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->gameplayStarted:Z

    iput-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->overworldPlayerDetected:Z

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleVisualMisses:I

    const-string v2, "Live"

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->message:Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->postInvalidate()V

    return-void

    :tre_battle_authority_inactive
    # gMain has left battle, so the cached BattleMon must disappear at once.
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pendingBattleOpponents:Ljava/util/List;

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pendingBattleConfirmations:I

    :tre_battle_authority_done
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->rawLocation:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    if-nez v9, :cond_9

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 496
    .local v9, "candidateForPlayer":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :cond_9
    move-object v12, v0

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_b

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_a

    goto :goto_2

    .line 498
    :cond_a
    move-object v12, v3

    goto :goto_3

    .line 497
    :cond_b
    :goto_2
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->read()Landroid/graphics/Bitmap;

    move-result-object v12

    .line 496
    :goto_3
    nop

    .line 499
    .local v12, "decodedOverworldPlayer":Landroid/graphics/Bitmap;
    if-eqz v12, :cond_d

    invoke-direct {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isUsablePlayerFrame(Landroid/graphics/Bitmap;)Z

    move-result v13

    if-eqz v13, :cond_d

    .line 500
    if-eqz v9, :cond_d

    .line 501
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

    if-eqz v13, :cond_c

    invoke-virtual {v13, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->hasActivePlayerEvent(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Z

    move-result v13

    goto :goto_4

    :cond_c
    move v13, v8

    :goto_4
    if-nez v13, :elite_player_event_checked

    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v14

    const-string v15, "pokemon_lazarus"
    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v13
    if-eqz v13, :lazarus_battle_event_checked
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;
    if-eqz v13, :lazarus_battle_event_checked
    invoke-virtual {v13, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->hasNearbyPlayerEvent(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Z
    move-result v13
    if-nez v13, :elite_player_event_checked
    :lazarus_battle_event_checked

    const-string v15, "pokemon_elite_redux"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13
    if-nez v13, :elite_player_event_checked
    const-string v15, "pokemon_eclat_pourpre"
    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v13

    :elite_player_event_checked
    if-eqz v13, :cond_d

    move v13, v8

    goto :goto_5

    :cond_d
    move v13, v2

    .line 499
    :goto_5
    nop

    # TRE's gMain gate confirms battle even if an overworld event lingers.
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v14

    const-string v15, "pokemon_team_rocket_edition_dragonsden"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :tre_battle_overworld_checked

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v14

    if-nez v14, :tre_battle_overworld_checked

    move v13, v2

    :tre_battle_overworld_checked

    .line 502
    .local v13, "hasOverworldPlayer":Z
    if-eqz v13, :cond_e

    .line 503
    iput-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->playerBitmap:Landroid/graphics/Bitmap;

    .line 504
    iput-boolean v8, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->overworldPlayerDetected:Z

    .line 505
    iput-boolean v8, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->gameplayStarted:Z

    goto :goto_6

    .line 506
    :cond_e
    move-object v14, v0

    check-cast v14, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_f

    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v14, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_10

    .line 507
    :cond_f
    iput-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->overworldPlayerDetected:Z

    .line 514
    :cond_10
    :goto_6
    move-object v14, v0

    check-cast v14, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_12

    .line 515
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v14, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_11

    .line 516
    sget-object v14, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->BATTLE_STATE_AUTHORITATIVE_GAMES:Ljava/util/Set;

    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v15

    invoke-interface {v14, v15}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_11

    .line 517
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    const/16 v15, 0x40

    invoke-virtual {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->hasBattleOpponentSprite(I)Z

    move-result v14

    if-eqz v14, :cond_12

    :cond_11
    iput-boolean v8, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->gameplayStarted:Z

    move v14, v8

    goto :goto_7

    :cond_12
    move v14, v2

    .line 514
    :goto_7
    nop

    .line 519
    .local v14, "hasBattleVisual":Z
    if-eqz v14, :cond_13

    move v15, v2

    goto :goto_8

    :cond_13
    iget v15, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleVisualMisses:I

    add-int/2addr v15, v8

    :goto_8
    iput v15, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleVisualMisses:I

    .line 520
    move-object v15, v0

    check-cast v15, Ljava/util/Collection;

    invoke-interface {v15}, Ljava/util/Collection;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_15

    if-nez v13, :cond_15

    if-eqz v14, :cond_15

    .line 521
    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pendingBattleOpponents:Ljava/util/List;

    invoke-static {v0, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_14

    .line 522
    iget v15, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pendingBattleConfirmations:I

    add-int/lit8 v4, v15, 0x1

    iput v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pendingBattleConfirmations:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    goto :goto_9

    .line 524
    :cond_14
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pendingBattleOpponents:Ljava/util/List;

    .line 525
    iput v8, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pendingBattleConfirmations:I

    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 527
    :goto_9
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pendingBattleConfirmations:I

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getBattleConfirmationsRequired()I

    move-result v5

    if-lt v4, v5, :cond_16

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_16

    .line 528
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    .line 529
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->selectedOpponent:I

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v5

    invoke-static {v5, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    invoke-static {v4, v2, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v4

    iput v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->selectedOpponent:I

    .line 530
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->postInvalidate()V

    goto :goto_a

    .line 533
    :cond_15
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pendingBattleOpponents:Ljava/util/List;

    .line 534
    iput v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pendingBattleConfirmations:I

    .line 536
    :cond_16
    :goto_a
    if-eqz v13, :battle_no_overworld_exit

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleVisualMisses:I

    const/16 v5, 0x1e

    if-ge v4, v5, :cond_17

    :battle_no_overworld_exit

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleVisualMisses:I

    const/16 v5, 0x64

    if-lt v4, v5, :cond_18

    .line 537
    :cond_17
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    .line 538
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pendingBattleOpponents:Ljava/util/List;

    .line 539
    iput v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pendingBattleConfirmations:I

    .line 541
    :cond_18
    move-object v4, v0

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_19

    if-nez v13, :cond_19

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_19

    return-void

    .line 543
    .end local v0    # "opponents":Ljava/util/List;
    .end local v9    # "candidateForPlayer":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .end local v12    # "decodedOverworldPlayer":Landroid/graphics/Bitmap;
    .end local v13    # "hasOverworldPlayer":Z
    .end local v14    # "hasBattleVisual":Z
    :cond_19
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->rawLocation:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    if-nez v0, :cond_1a

    return-void

    :cond_1a
    move-object v4, v0

    .line 544
    .local v4, "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 545
    .local v5, "confirmed":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    if-eqz v5, :cond_1c

    .line 546
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v0

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v9

    if-ne v0, v9, :cond_1c

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v0

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v9

    if-ne v0, v9, :cond_1c

    .line 547
    invoke-direct {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapRelativePath(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapRelativePath(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    goto :goto_b

    :cond_1b
    move v0, v2

    goto :goto_c

    :cond_1c
    :goto_b
    move v0, v8

    .line 545
    :goto_c
    move v9, v0

    .line 548
    .local v9, "candidateMapChanged":Z
    if-nez v9, :cond_1e

    iget-wide v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollNumber:J

    rem-long/2addr v12, v10

    cmp-long v0, v12, v6

    if-eqz v0, :cond_1e

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->playerBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1d

    goto :goto_d

    .line 575
    :cond_1d
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->gameplayStarted:Z

    if-eqz v0, :cond_29

    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->overworldPlayerDetected:Z

    if-eqz v0, :cond_29

    .line 578
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v12

    .line 1849
    const/4 v0, 0x0

    .line 578
    .local v0, "$i$a$-synchronized-FireRedTrackingView$pollDetails$7":I
    :try_start_0
    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .end local v0    # "$i$a$-synchronized-FireRedTrackingView$pollDetails$7":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v12

    goto/16 :goto_13

    :catchall_0
    move-exception v0

    monitor-exit v12

    throw v0

    .line 549
    :cond_1e
    :goto_d
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->read()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 550
    .local v0, "decodedPlayer":Landroid/graphics/Bitmap;
    iget-boolean v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->gameplayStarted:Z

    if-eqz v12, :cond_20

    if-eqz v9, :cond_1f

    goto :goto_e

    :cond_1f
    move v12, v2

    goto :goto_f

    :cond_20
    :goto_e
    move v12, v8

    .line 551
    .local v12, "requiresIdentityConfirmation":Z
    :goto_f
    if-eqz v0, :cond_23

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isUsablePlayerFrame(Landroid/graphics/Bitmap;)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 552
    if-eqz v12, :cond_22

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

    if-eqz v13, :cond_21

    invoke-virtual {v13, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->hasActivePlayerEvent(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Z

    move-result v13

    goto :goto_10

    :cond_21
    move v13, v8

    :goto_10
    if-nez v13, :elite_overworld_event_checked

    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v14

    const-string v15, "pokemon_lazarus"
    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v13
    if-eqz v13, :lazarus_overworld_event_checked
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;
    if-eqz v13, :lazarus_overworld_event_checked
    invoke-virtual {v13, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->hasNearbyPlayerEvent(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Z
    move-result v13
    if-nez v13, :elite_overworld_event_checked
    :lazarus_overworld_event_checked

    const-string v15, "pokemon_elite_redux"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13
    if-nez v13, :elite_overworld_event_checked
    const-string v15, "pokemon_eclat_pourpre"
    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v13

    :elite_overworld_event_checked
    if-eqz v13, :cond_23

    :cond_22
    move v13, v8

    goto :goto_11

    :cond_23
    move v13, v2

    .line 551
    :goto_11
    nop

    .line 553
    .local v13, "playerConfirmed":Z
    if-eqz v0, :cond_26

    move-object v14, v0

    .line 1849
    .local v14, "it":Landroid/graphics/Bitmap;
    const/4 v15, 0x0

    .line 553
    .local v15, "$i$a$-takeIf-FireRedTrackingView$pollDetails$4":I
    nop

    .end local v14    # "it":Landroid/graphics/Bitmap;
    .end local v15    # "$i$a$-takeIf-FireRedTrackingView$pollDetails$4":I
    if-eqz v13, :cond_24

    move-object v14, v0

    goto :goto_12

    :cond_24
    move-object v14, v3

    :goto_12
    if-eqz v14, :cond_26

    .local v14, "bitmap":Landroid/graphics/Bitmap;
    const/4 v15, 0x0

    .line 554
    .local v15, "$i$a$-let-FireRedTrackingView$pollDetails$5":I
    iput-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->playerBitmap:Landroid/graphics/Bitmap;

    .line 555
    iput-boolean v8, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->overworldPlayerDetected:Z

    .line 556
    iput-boolean v8, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->gameplayStarted:Z

    .line 557
    iput v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollsWithoutPlayer:I

    .line 558
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v6

    iput-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    .line 559
    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->loadMap(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Z

    move-result v6

    if-nez v6, :cond_25

    .line 560
    iput-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->overworldPlayerDetected:Z

    .line 561
    const-string v2, "Transition"

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->message:Ljava/lang/String;

    .line 562
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->postInvalidate()V

    .line 563
    return-void

    .line 565
    :cond_25
    nop

    .end local v14    # "bitmap":Landroid/graphics/Bitmap;
    .end local v15    # "$i$a$-let-FireRedTrackingView$pollDetails$5":I
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 553
    goto :goto_13

    .line 565
    :cond_26
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v14
    const-string v15, "pokemon_water_blue"
    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v14
    if-eqz v14, :water_blue_no_sprite
    if-eqz v4, :water_blue_no_sprite
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    const/4 v15, 0x7
    invoke-virtual {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprite(I)Landroid/graphics/Bitmap;
    move-result-object v14
    if-eqz v14, :water_blue_no_sprite
    iput-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->playerBitmap:Landroid/graphics/Bitmap;
    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->loadMap(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Z
    move-result v14
    if-eqz v14, :water_blue_no_sprite
    iput-boolean v8, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->gameplayStarted:Z
    iput-boolean v8, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->overworldPlayerDetected:Z
    iput v2, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollsWithoutPlayer:I
    goto :goto_13
    :water_blue_no_sprite
    move-object v6, v1

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    .local v6, "$this$pollDetails_u24lambda_u2428":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    const/4 v7, 0x0

    .line 566
    .local v7, "$i$a$-run-FireRedTrackingView$pollDetails$6":I
    iput-boolean v2, v6, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->overworldPlayerDetected:Z

    .line 567
    iget v14, v6, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollsWithoutPlayer:I

    add-int/2addr v14, v8

    iput v14, v6, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollsWithoutPlayer:I

    .line 572
    iget-boolean v14, v6, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->gameplayStarted:Z

    if-nez v14, :cond_27

    iget-object v14, v6, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_27

    iput-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 573
    :cond_27
    iget-boolean v14, v6, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->gameplayStarted:Z

    if-eqz v14, :cond_28

    const-string v14, "Transition"

    iput-object v14, v6, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->message:Ljava/lang/String;

    .line 574
    :cond_28
    nop

    .end local v6    # "$this$pollDetails_u24lambda_u2428":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .end local v7    # "$i$a$-run-FireRedTrackingView$pollDetails$6":I
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 565
    nop

    .line 580
    .end local v0    # "decodedPlayer":Landroid/graphics/Bitmap;
    .end local v12    # "requiresIdentityConfirmation":Z
    .end local v13    # "playerConfirmed":Z
    :cond_29
    :goto_13
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->gameplayStarted:Z

    if-nez v0, :cond_2a

    .line 581
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Waiting for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " gameplay"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->message:Ljava/lang/String;

    .line 582
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->postInvalidate()V

    .line 583
    return-void

    .line 585
    :cond_2a
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->overworldPlayerDetected:Z

    if-nez v0, :cond_39

    .line 586
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 587
    .local v3, "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->party:Ljava/util/List;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    .line 588
    .local v6, "lead":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSceneLayout()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getFollowerLocalId()Ljava/lang/Integer;

    move-result-object v7

    .line 589
    .local v7, "followerLocalId":Ljava/lang/Integer;
    if-eqz v7, :cond_30

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$none$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 1854
    .local v12, "$i$f$none":I
    instance-of v13, v0, Ljava/util/Collection;

    if-eqz v13, :cond_2b

    move-object v13, v0

    check-cast v13, Ljava/util/Collection;

    invoke-interface {v13}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_2b

    goto :goto_17

    .line 1855
    :cond_2b
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_14
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_2f

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .local v15, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/16 v16, 0x0

    .line 589
    .local v16, "$i$a$-none-FireRedTrackingView$pollDetails$needsFollower$1":I
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v2

    if-nez v7, :cond_2c

    goto :goto_15

    :cond_2c
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ne v2, v8, :cond_2d

    const/4 v2, 0x1

    goto :goto_16

    :cond_2d
    :goto_15
    const/4 v2, 0x0

    .line 1855
    .end local v15    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v16    # "$i$a$-none-FireRedTrackingView$pollDetails$needsFollower$1":I
    :goto_16
    if-eqz v2, :cond_2e

    const/4 v8, 0x0

    goto :goto_17

    :cond_2e
    const/4 v2, 0x0

    const/4 v8, 0x1

    goto :goto_14

    .line 1856
    .end local v14    # "element$iv":Ljava/lang/Object;
    :cond_2f
    const/4 v8, 0x1

    .line 589
    .end local v0    # "$this$none$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$none":I
    :goto_17
    if-eqz v8, :cond_30

    const/4 v0, 0x1

    goto :goto_18

    :cond_30
    const/4 v0, 0x0

    :goto_18
    move v2, v0

    .line 590
    .local v2, "needsFollower":Z
    if-eqz v3, :cond_38

    if-eqz v6, :cond_38

    if-nez v2, :cond_32

    iget-wide v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollNumber:J

    rem-long/2addr v12, v10

    const-wide/16 v10, 0x0

    cmp-long v0, v12, v10

    if-nez v0, :cond_31

    goto :goto_19

    :cond_31
    move/from16 v22, v2

    move-object/from16 v23, v3

    goto/16 :goto_1f

    .line 591
    :cond_32
    :goto_19
    nop

    .line 595
    nop

    .line 591
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

    if-eqz v0, :cond_37

    .line 592
    nop

    .line 593
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->getSpeciesId()I

    move-result v8

    .line 594
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny()Z

    move-result v10

    .line 591
    invoke-virtual {v0, v3, v8, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->readTrustedFollower(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;IZ)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    move-result-object v0

    .line 595
    if-eqz v0, :cond_36

    .line 591
    nop

    .line 595
    move-object v8, v0

    .local v8, "follower":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/4 v10, 0x0

    .line 596
    .local v10, "$i$a$-let-FireRedTrackingView$pollDetails$8":I
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v11

    const/4 v0, 0x0

    .line 597
    .local v0, "$i$a$-synchronized-FireRedTrackingView$pollDetails$8$1":I
    :try_start_1
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;

    check-cast v12, Ljava/lang/Iterable;

    .local v12, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 1857
    .local v13, "$i$f$filterNot":I
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    check-cast v14, Ljava/util/Collection;

    .local v14, "destination$iv$iv":Ljava/util/Collection;
    move-object v15, v12

    .local v15, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 1858
    .local v16, "$i$f$filterNotTo":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_1a
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_35

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v19, v18

    move/from16 v18, v0

    move-object/from16 v0, v19

    .local v0, "element$iv$iv":Ljava/lang/Object;
    .local v18, "$i$a$-synchronized-FireRedTrackingView$pollDetails$8$1":I
    move-object/from16 v19, v0

    check-cast v19, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .local v19, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/16 v21, 0x0

    .line 597
    .local v21, "$i$a$-filterNot-FireRedTrackingView$pollDetails$8$1$1":I
    move/from16 v22, v2

    .end local v2    # "needsFollower":Z
    .local v22, "needsFollower":Z
    :try_start_2
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object/from16 v23, v3

    .end local v3    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .local v23, "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :try_start_3
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v3

    if-ne v2, v3, :cond_33

    const/4 v2, 0x1

    goto :goto_1b

    :cond_33
    const/4 v2, 0x0

    .line 1858
    .end local v19    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v21    # "$i$a$-filterNot-FireRedTrackingView$pollDetails$8$1$1":I
    :goto_1b
    if-nez v2, :cond_34

    invoke-interface {v14, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_34
    move/from16 v0, v18

    move/from16 v2, v22

    move-object/from16 v3, v23

    goto :goto_1a

    .line 596
    .end local v0    # "element$iv$iv":Ljava/lang/Object;
    .end local v12    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$filterNot":I
    .end local v14    # "destination$iv$iv":Ljava/util/Collection;
    .end local v15    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$filterNotTo":I
    .end local v18    # "$i$a$-synchronized-FireRedTrackingView$pollDetails$8$1":I
    .end local v23    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local v3    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :catchall_1
    move-exception v0

    move-object/from16 v23, v3

    .end local v3    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local v23    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    goto :goto_1c

    .line 1859
    .end local v22    # "needsFollower":Z
    .end local v23    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .local v0, "$i$a$-synchronized-FireRedTrackingView$pollDetails$8$1":I
    .restart local v2    # "needsFollower":Z
    .restart local v3    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local v12    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .restart local v13    # "$i$f$filterNot":I
    .restart local v14    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v15    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .restart local v16    # "$i$f$filterNotTo":I
    :cond_35
    move/from16 v18, v0

    move/from16 v22, v2

    move-object/from16 v23, v3

    .end local v0    # "$i$a$-synchronized-FireRedTrackingView$pollDetails$8$1":I
    .end local v2    # "needsFollower":Z
    .end local v3    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .end local v14    # "destination$iv$iv":Ljava/util/Collection;
    .end local v15    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$filterNotTo":I
    .restart local v18    # "$i$a$-synchronized-FireRedTrackingView$pollDetails$8$1":I
    .restart local v22    # "needsFollower":Z
    .restart local v23    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    move-object v0, v14

    check-cast v0, Ljava/util/List;

    .line 1857
    nop

    .end local v12    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$filterNot":I
    check-cast v0, Ljava/util/Collection;

    .line 597
    invoke-static {v0, v8}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;

    .line 598
    nop

    .end local v18    # "$i$a$-synchronized-FireRedTrackingView$pollDetails$8$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 596
    monitor-exit v11

    .line 599
    nop

    .end local v8    # "follower":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v10    # "$i$a$-let-FireRedTrackingView$pollDetails$8":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 595
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_1e

    .line 596
    .restart local v8    # "follower":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .restart local v10    # "$i$a$-let-FireRedTrackingView$pollDetails$8":I
    :catchall_2
    move-exception v0

    goto :goto_1c

    .end local v22    # "needsFollower":Z
    .end local v23    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local v2    # "needsFollower":Z
    .restart local v3    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :catchall_3
    move-exception v0

    move/from16 v22, v2

    move-object/from16 v23, v3

    .end local v2    # "needsFollower":Z
    .end local v3    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local v22    # "needsFollower":Z
    .restart local v23    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :goto_1c
    monitor-exit v11

    throw v0

    .line 595
    .end local v8    # "follower":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v10    # "$i$a$-let-FireRedTrackingView$pollDetails$8":I
    .end local v22    # "needsFollower":Z
    .end local v23    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local v2    # "needsFollower":Z
    .restart local v3    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :cond_36
    move/from16 v22, v2

    move-object/from16 v23, v3

    .end local v2    # "needsFollower":Z
    .end local v3    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local v22    # "needsFollower":Z
    .restart local v23    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    goto :goto_1d

    .line 591
    .end local v22    # "needsFollower":Z
    .end local v23    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local v2    # "needsFollower":Z
    .restart local v3    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :cond_37
    move/from16 v22, v2

    move-object/from16 v23, v3

    .end local v2    # "needsFollower":Z
    .end local v3    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local v22    # "needsFollower":Z
    .restart local v23    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :goto_1d
    nop

    :goto_1e
    goto :goto_1f

    .line 590
    .end local v22    # "needsFollower":Z
    .end local v23    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local v2    # "needsFollower":Z
    .restart local v3    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :cond_38
    move/from16 v22, v2

    move-object/from16 v23, v3

    .line 601
    .end local v2    # "needsFollower":Z
    .end local v3    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local v22    # "needsFollower":Z
    .restart local v23    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :goto_1f
    const-string v0, "Transition"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->message:Ljava/lang/String;

    .line 602
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->postInvalidate()V

    .line 603
    return-void

    .line 605
    .end local v6    # "lead":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    .end local v7    # "followerLocalId":Ljava/lang/Integer;
    .end local v22    # "needsFollower":Z
    .end local v23    # "retainedLocation":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :cond_39
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    if-nez v0, :cond_3a

    return-void

    :cond_3a
    move-object v2, v0

    .line 606
    .local v2, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v0, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    .line 607
    .local v6, "confirmedMapKey":Lkotlin/Pair;
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastKnownObjectMap:Lkotlin/Pair;

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    .line 608
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastKnownObjectPositions:Ljava/util/Map;

    .line 609
    iput-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastKnownObjectMap:Lkotlin/Pair;

    .line 611
    :cond_3b
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->overworldPlayerDetected:Z

    if-eqz v0, :cond_43

    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollNumber:J

    rem-long/2addr v7, v10

    const-wide/16 v12, 0x0

    cmp-long v0, v7, v12

    if-eqz v0, :cond_3c

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_43

    .line 615
    :cond_3c
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->party:Ljava/util/List;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    .line 616
    .local v0, "lead":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    nop

    .line 620
    nop

    .line 616
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

    if-eqz v7, :cond_42

    .line 617
    nop

    .line 618
    if-eqz v0, :cond_3d

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->getSpeciesId()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    goto :goto_20

    :cond_3d
    move-object v8, v3

    .line 619
    :goto_20
    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny()Z

    move-result v12

    goto :goto_21

    :cond_3e
    const/4 v12, 0x0

    .line 616
    :goto_21
    invoke-virtual {v7, v2, v8, v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->read(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/lang/Integer;Z)Ljava/util/List;

    move-result-object v7

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v12
    const-string v13, "pokemon_lazarus"
    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v12
    if-nez v12, :live_scene_lazarus
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v12
    const-string v13, "pokemon_eclat_pourpre"
    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v12
    if-eqz v12, :lazarus_scene_merged
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->loadedDataMap:Lkotlin/Pair;
    invoke-static {v6, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v12
    if-eqz v12, :lazarus_scene_merged
    const-wide/32 v13, 0x2036e38
    goto :live_scene_read
    :live_scene_lazarus
    const-wide/32 v13, 0x2005648
    :live_scene_read
    if-eqz v7, :lazarus_scene_merged
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    const/16 v15, 0x240
    invoke-virtual {v12, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B
    move-result-object v12
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;
    invoke-virtual {v13, v12, v14, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->mergeActiveEventSprites([BLjava/util/List;Ljava/util/List;)Ljava/util/List;
    move-result-object v7
    :lazarus_scene_merged

    .line 620
    if-eqz v7, :cond_42

    .line 616
    nop

    .line 620
    move-object v8, v7

    .line 1849
    .local v8, "it":Ljava/util/List;
    const/4 v12, 0x0

    .line 620
    .local v12, "$i$a$-takeIf-FireRedTrackingView$pollDetails$9":I
    move-object v13, v8

    check-cast v13, Ljava/util/Collection;

    invoke-interface {v13}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    .end local v8    # "it":Ljava/util/List;
    .end local v12    # "$i$a$-takeIf-FireRedTrackingView$pollDetails$9":I
    if-nez v13, :cond_3f

    goto :goto_22

    :cond_3f
    move-object v7, v3

    :goto_22
    if-eqz v7, :cond_42

    .line 616
    nop

    .line 620
    nop

    .local v7, "sprites":Ljava/util/List;
    const/4 v8, 0x0

    .line 621
    .local v8, "$i$a$-let-FireRedTrackingView$pollDetails$10":I
    iput-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;

    .line 622
    move-object v12, v7

    check-cast v12, Ljava/lang/Iterable;

    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v12

    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda32;

    invoke-direct {v13}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda32;-><init>()V

    .line 623
    invoke-static {v12, v13}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v12

    .line 624
    nop

    .local v12, "$this$associate$iv":Lkotlin/sequences/Sequence;
    const/4 v13, 0x0

    .line 1860
    .local v13, "$i$f$associate":I
    new-instance v14, Ljava/util/LinkedHashMap;

    invoke-direct {v14}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v14, Ljava/util/Map;

    .local v14, "destination$iv$iv":Ljava/util/Map;
    move-object v15, v12

    .local v15, "$this$associateTo$iv$iv":Lkotlin/sequences/Sequence;
    const/16 v21, 0x0

    .line 1861
    .local v21, "$i$f$associateTo":I
    invoke-interface {v15}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v22

    :goto_23
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_40

    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    .line 1862
    .local v23, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v24, v23

    check-cast v24, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .local v24, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/16 v25, 0x0

    .line 624
    .local v25, "$i$a$-associate-FireRedTrackingView$pollDetails$10$observedPositions$2":I
    invoke-virtual/range {v24 .. v24}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v26

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual/range {v24 .. v24}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v26

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual/range {v24 .. v24}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    invoke-static {v3, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .line 1862
    .end local v24    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v25    # "$i$a$-associate-FireRedTrackingView$pollDetails$10$observedPositions$2":I
    invoke-virtual {v3}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v3}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v14, v10, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x0

    const-wide/16 v10, 0x4

    goto :goto_23

    .line 1864
    .end local v23    # "element$iv$iv":Ljava/lang/Object;
    :cond_40
    nop

    .line 1860
    .end local v14    # "destination$iv$iv":Ljava/util/Map;
    .end local v15    # "$this$associateTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v21    # "$i$f$associateTo":I
    nop

    .line 624
    .end local v12    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    .end local v13    # "$i$f$associate":I
    nop

    .line 622
    move-object v3, v14

    .line 625
    .local v3, "observedPositions":Ljava/util/Map;
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_41

    .line 626
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastKnownObjectPositions:Ljava/util/Map;

    invoke-static {v10, v3}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v10

    iput-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastKnownObjectPositions:Ljava/util/Map;

    .line 628
    :cond_41
    nop

    .end local v3    # "observedPositions":Ljava/util/Map;
    .end local v7    # "sprites":Ljava/util/List;
    .end local v8    # "$i$a$-let-FireRedTrackingView$pollDetails$10":I
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 620
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_24

    .line 616
    :cond_42
    nop

    .end local v0    # "lead":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    :goto_24
    nop

    .line 630
    :cond_43
    move-object v3, v6

    .line 631
    .local v3, "mapKey":Lkotlin/Pair;
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->loadedDataMap:Lkotlin/Pair;

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v7, 0x1

    xor-int/2addr v0, v7

    move v8, v0

    .line 632
    .local v8, "mapChanged":Z
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->runtimeMapReader:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;

    if-eqz v0, :cond_46

    if-nez v8, :cond_44

    iget-wide v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollNumber:J

    const-wide/16 v12, 0x19

    rem-long/2addr v10, v12

    const-wide/16 v12, 0x0

    cmp-long v0, v10, v12

    if-nez v0, :cond_46

    .line 633
    :cond_44
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->runtimeMapReader:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v10

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v11

    invoke-virtual {v0, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->read(II)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_46

    move-object v10, v0

    .local v10, "liveMap":Landroid/graphics/Bitmap;
    const/4 v11, 0x0

    .line 634
    .local v11, "$i$a$-let-FireRedTrackingView$pollDetails$11":I
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v12

    const/4 v0, 0x0

    .line 635
    .local v0, "$i$a$-synchronized-FireRedTrackingView$pollDetails$11$1":I
    :try_start_4
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 636
    .local v13, "active":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    if-eqz v13, :cond_45

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v14

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v15

    if-ne v14, v15, :cond_45

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v14

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v15

    if-ne v14, v15, :cond_45

    .line 637
    iput-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 639
    :cond_45
    nop

    .end local v0    # "$i$a$-synchronized-FireRedTrackingView$pollDetails$11$1":I
    .end local v13    # "active":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 634
    monitor-exit v12

    .line 640
    nop

    .end local v10    # "liveMap":Landroid/graphics/Bitmap;
    .end local v11    # "$i$a$-let-FireRedTrackingView$pollDetails$11":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 633
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_25

    .line 634
    .restart local v10    # "liveMap":Landroid/graphics/Bitmap;
    .restart local v11    # "$i$a$-let-FireRedTrackingView$pollDetails$11":I
    :catchall_4
    move-exception v0

    monitor-exit v12

    throw v0

    .line 642
    .end local v10    # "liveMap":Landroid/graphics/Bitmap;
    .end local v11    # "$i$a$-let-FireRedTrackingView$pollDetails$11":I
    :cond_46
    :goto_25
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    if-eqz v0, :cond_48

    .line 643
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v10

    .line 644
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v11

    .line 645
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

    if-eqz v12, :cond_47

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->lastPlayerFacingDirection()Ljava/lang/Integer;

    move-result-object v12

    goto :goto_26

    :cond_47
    const/4 v12, 0x0

    .line 642
    :goto_26
    invoke-virtual {v0, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->read(IILjava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    move-result-object v0

    goto :goto_27

    :cond_48
    const/4 v0, 0x0

    .line 647
    .local v0, "currentSurface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    :goto_27
    if-nez v0, :heart_soul_surface_ready

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v10

    const-string v11, "pokemon_heart_and_soul"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :seaglass_or_heart_soul_land

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v10
    const-string v11, "pokemon_emerald_seaglass"
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-nez v10, :seaglass_or_heart_soul_land

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v10
    const-string v11, "pokemon_odyssey_ii_demo"
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-nez v10, :seaglass_or_heart_soul_land

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v10
    const-string v11, "pokemon_water_blue"
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-eqz v10, :heart_soul_surface_ready

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v10
    const/4 v11, 0x1
    if-ne v10, v11, :heart_soul_surface_ready

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v10
    if-nez v10, :heart_soul_surface_ready

    :seaglass_or_heart_soul_land

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->LAND:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    :heart_soul_surface_ready
    if-eqz v8, :cond_4b

    .line 648
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v11

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v12

    invoke-virtual {v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->objects(II)Ljava/util/List;

    move-result-object v10

    iput-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapObjects:Ljava/util/List;

    .line 649
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v11

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v12

    invoke-virtual {v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->items(II)Ljava/util/List;

    move-result-object v10

    .line 650
    .local v10, "authoredItems":Ljava/util/List;
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v11

    const-string v12, "mariomon"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_49

    .line 651
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapObjects:Ljava/util/List;

    check-cast v11, Ljava/lang/Iterable;

    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v11

    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda33;

    invoke-direct {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda33;-><init>()V

    .line 652
    invoke-static {v11, v12}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v11

    .line 653
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda34;

    invoke-direct {v12, v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda34;-><init>(Ljava/util/List;)V

    invoke-static {v11, v12}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v11

    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda1;-><init>()V

    .line 654
    invoke-static {v11, v12}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v11

    .line 665
    invoke-static {v11}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v11

    goto :goto_28

    .line 666
    :cond_49
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v11

    .line 650
    :goto_28
    nop

    .line 667
    .local v11, "mariomonBlocks":Ljava/util/List;
    move-object v12, v10

    check-cast v12, Ljava/util/Collection;

    move-object v13, v11

    check-cast v13, Ljava/lang/Iterable;

    invoke-static {v12, v13}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v12

    iput-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapItems:Ljava/util/List;

    .line 668
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapItems:Ljava/util/List;

    iput-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 669
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->itemStateReader:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapItems:Ljava/util/List;

    invoke-virtual {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;->unclaimedOrNull(Ljava/util/List;)Ljava/util/List;

    move-result-object v12

    if-eqz v12, :cond_4a

    .line 1849
    .local v12, "it":Ljava/util/List;
    const/4 v13, 0x0

    .line 669
    .local v13, "$i$a$-let-FireRedTrackingView$pollDetails$12":I
    iput-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->unclaimedMapItems:Ljava/util/List;

    .end local v12    # "it":Ljava/util/List;
    .end local v13    # "$i$a$-let-FireRedTrackingView$pollDetails$12":I
    sget-object v12, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    sget-object v12, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 670
    :cond_4a
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;->read()Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;

    move-result-object v12

    iput-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->flags:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;

    .line 671
    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->loadedDataMap:Lkotlin/Pair;

    .end local v10    # "authoredItems":Ljava/util/List;
    .end local v11    # "mariomonBlocks":Ljava/util/List;
    goto :goto_29

    .line 672
    :cond_4b
    iget-wide v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollNumber:J

    const-wide/16 v12, 0x4

    rem-long/2addr v10, v12

    const-wide/16 v12, 0x0

    cmp-long v10, v10, v12

    if-nez v10, :cond_4e

    .line 673
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->itemStateReader:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapItems:Ljava/util/List;

    invoke-virtual {v10, v11}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;->unclaimedOrNull(Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    if-eqz v10, :cond_4c

    .line 1849
    .local v10, "it":Ljava/util/List;
    const/4 v11, 0x0

    .line 673
    .local v11, "$i$a$-let-FireRedTrackingView$pollDetails$13":I
    iput-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->unclaimedMapItems:Ljava/util/List;

    .end local v10    # "it":Ljava/util/List;
    .end local v11    # "$i$a$-let-FireRedTrackingView$pollDetails$13":I
    sget-object v10, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    sget-object v10, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 674
    :cond_4c
    iget-wide v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollNumber:J

    const-wide/16 v12, 0xc

    rem-long/2addr v10, v12

    const-wide/16 v12, 0x0

    cmp-long v10, v10, v12

    if-nez v10, :cond_4e

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;->read()Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;

    move-result-object v10

    if-nez v10, :cond_4d

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->flags:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;

    :cond_4d
    iput-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->flags:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;

    .line 676
    :cond_4e
    :goto_29
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v10

    const-string v11, "mariomon"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_53

    .line 680
    if-eqz v0, :cond_52

    move-object v10, v0

    .local v10, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    const/4 v11, 0x0

    .line 681
    .local v11, "$i$a$-let-FireRedTrackingView$pollDetails$resolvedEncounters$1":I
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v13

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v14

    invoke-virtual {v12, v13, v14, v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->encounters(IILcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)Ljava/util/List;

    move-result-object v12

    .line 682
    .local v12, "direct":Ljava/util/List;
    move-object v13, v12

    check-cast v13, Ljava/util/Collection;

    invoke-interface {v13}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_4f

    const/4 v13, 0x0

    .line 683
    .local v13, "$i$a$-ifEmpty-FireRedTrackingView$pollDetails$resolvedEncounters$1$values$1":I
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v15

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v7

    invoke-virtual {v14, v15, v7, v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->encounters(IILcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)Ljava/util/List;

    move-result-object v13

    .line 682
    .end local v13    # "$i$a$-ifEmpty-FireRedTrackingView$pollDetails$resolvedEncounters$1$values$1":I
    nop

    :cond_4f
    move-object v7, v13

    check-cast v7, Ljava/util/List;

    .line 685
    .local v7, "values":Ljava/util/List;
    move-object v13, v7

    .line 1849
    .local v13, "it":Ljava/util/List;
    const/4 v14, 0x0

    .line 685
    .local v14, "$i$a$-takeIf-FireRedTrackingView$pollDetails$resolvedEncounters$1$1":I
    move-object v15, v13

    check-cast v15, Ljava/util/Collection;

    invoke-interface {v15}, Ljava/util/Collection;->isEmpty()Z

    move-result v15

    .end local v13    # "it":Ljava/util/List;
    .end local v14    # "$i$a$-takeIf-FireRedTrackingView$pollDetails$resolvedEncounters$1$1":I
    if-nez v15, :cond_50

    move-object v13, v7

    goto :goto_2a

    :cond_50
    const/4 v13, 0x0

    :goto_2a
    if-eqz v13, :cond_51

    .line 1849
    .restart local v13    # "it":Ljava/util/List;
    const/4 v14, 0x0

    .line 685
    .local v14, "$i$a$-let-FireRedTrackingView$pollDetails$resolvedEncounters$1$2":I
    invoke-static {v10, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    .end local v13    # "it":Ljava/util/List;
    .end local v14    # "$i$a$-let-FireRedTrackingView$pollDetails$resolvedEncounters$1$2":I
    goto :goto_2b

    :cond_51
    const/4 v13, 0x0

    .line 680
    .end local v7    # "values":Ljava/util/List;
    .end local v10    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .end local v11    # "$i$a$-let-FireRedTrackingView$pollDetails$resolvedEncounters$1":I
    .end local v12    # "direct":Ljava/util/List;
    :goto_2b
    goto :goto_2c

    :cond_52
    const/4 v13, 0x0

    goto :goto_2c

    .line 688
    :cond_53
    if-eqz v0, :cond_54

    move-object v7, v0

    .local v7, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    const/4 v10, 0x0

    .line 689
    .local v10, "$i$a$-let-FireRedTrackingView$pollDetails$resolvedEncounters$2":I
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v12

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v13

    invoke-virtual {v11, v12, v13, v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->encounters(IILcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)Ljava/util/List;

    move-result-object v11

    invoke-static {v7, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    .line 688
    .end local v7    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .end local v10    # "$i$a$-let-FireRedTrackingView$pollDetails$resolvedEncounters$2":I
    goto :goto_2c

    :cond_54
    const/4 v13, 0x0

    .line 676
    :goto_2c
    move-object v7, v13

    .line 692
    .local v7, "resolvedEncounters":Lkotlin/Pair;
    if-eqz v7, :cond_55

    invoke-virtual {v7}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    goto :goto_2d

    :cond_55
    const/4 v10, 0x0

    .line 693
    .local v10, "resolvedSurface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    :goto_2d
    if-nez v8, :cond_57

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    if-ne v10, v11, :cond_57

    if-eqz v7, :cond_56

    invoke-virtual {v7}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    goto :goto_2e

    :cond_56
    const/4 v11, 0x0

    :goto_2e
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->encounters:Ljava/util/List;

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_5a

    .line 694
    :cond_57
    iput-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    .line 695
    if-eqz v7, :cond_58

    invoke-virtual {v7}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    goto :goto_2f

    :cond_58
    const/4 v11, 0x0

    :goto_2f
    if-nez v11, :cond_59

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v11

    :cond_59
    iput-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->encounters:Ljava/util/List;

    .line 697
    :cond_5a
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v11

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v12

    if-ne v11, v12, :cond_5c

    .line 698
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v11

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v12

    if-ne v11, v12, :cond_5c

    .line 699
    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapRelativePath(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapRelativePath(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_5b

    goto :goto_30

    :cond_5b
    const/16 v20, 0x0

    goto :goto_31

    :cond_5c
    :goto_30
    const/16 v20, 0x1

    .line 697
    :goto_31
    move/from16 v11, v20

    .line 700
    .local v11, "pendingMapChange":Z
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getUseLiveBackgroundPalettes()Z

    move-result v12

    if-eqz v12, :cond_5e

    if-nez v8, :cond_5d

    iget-wide v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->pollNumber:J

    const-wide/16 v14, 0x19

    rem-long/2addr v12, v14

    const-wide/16 v14, 0x0

    cmp-long v12, v12, v14

    if-nez v12, :cond_5e

    .line 701
    :cond_5d
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->refreshLiveBackgroundPalette()V

    .line 703
    :cond_5e
    nop

    .line 704
    if-eqz v11, :cond_5f

    const-string v12, "Transition"

    goto :goto_32

    .line 705
    :cond_5f
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-nez v12, :cond_60

    const-string v12, "Map artwork is not installed for this location"

    goto :goto_32

    .line 706
    :cond_60
    const-string v12, "Live"

    .line 703
    :goto_32
    iput-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->message:Ljava/lang/String;

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatOam:[B
    if-eqz v12, :eclat_details_rebind_done
    invoke-direct {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->rebindEclatOamSlots([B)V
    :eclat_details_rebind_done
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->refreshEclatFrames()V

    .line 708
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->postInvalidate()V

    .line 709
    return-void
.end method

.method private static final pollDetails$lambda$37$lambda$35(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 623
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getGraphicsId()I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final pollDetails$lambda$40(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 652
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getGraphicsId()I

    move-result v0

    const/16 v1, 0x3b

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getFlag()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final pollDetails$lambda$42(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Z
    .locals 10
    .param p0, "$authoredItems"    # Ljava/util/List;
    .param p1, "block"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    const-string v0, "block"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 653
    move-object v0, p0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1951
    .local v1, "$i$f$any":I
    instance-of v2, v0, Ljava/util/Collection;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 1952
    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    .local v5, "it":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    const/4 v6, 0x0

    .line 653
    .local v6, "$i$a$-any-FireRedTrackingView$pollDetails$mariomonBlocks$2$1":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getX()I

    move-result v7

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getX()I

    move-result v8

    const/4 v9, 0x1

    if-ne v7, v8, :cond_2

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getY()I

    move-result v7

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getY()I

    move-result v8

    if-ne v7, v8, :cond_2

    move v5, v9

    goto :goto_0

    :cond_2
    move v5, v3

    .line 1952
    .end local v5    # "it":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    .end local v6    # "$i$a$-any-FireRedTrackingView$pollDetails$mariomonBlocks$2$1":I
    :goto_0
    if-eqz v5, :cond_1

    move v3, v9

    goto :goto_1

    .line 1953
    .end local v4    # "element$iv":Ljava/lang/Object;
    :cond_3
    nop

    .line 653
    .end local v0    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$any":I
    :goto_1
    return v3
.end method

.method private static final pollDetails$lambda$43(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    .locals 9
    .param p0, "block"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    const-string v0, "block"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 655
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    .line 656
    nop

    .line 657
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getX()I

    move-result v3

    .line 658
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getY()I

    move-result v4

    .line 659
    nop

    .line 660
    nop

    .line 661
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getFlag()I

    move-result v7

    .line 662
    nop

    .line 655
    const-string v2, "pickup"

    const/4 v5, 0x0

    const-string v6, "Question Block"

    const/4 v8, -0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;-><init>(Ljava/lang/String;IIILjava/lang/String;II)V

    .line 663
    return-object v0
.end method

.method private final updateEclatNativeMotion(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V
    .locals 13
    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatOam:[B
    const/4 v11, -0x1
    const/4 v12, 0x0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;
    if-eqz v0, :eclat_native_read_scroll
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
    :eclat_native_find_player
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :eclat_native_read_scroll
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z
    move-result v0
    if-eqz v0, :eclat_native_find_player
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveOamSlot()I
    move-result v11
    if-gez v11, :eclat_native_player_ready
    goto :eclat_native_read_scroll
    :eclat_native_player_ready
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object v2
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I
    move-result v12
    :eclat_native_read_scroll
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->locationClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    const-wide/32 v1, 0x4000014
    const/4 v3, 0x4
    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B
    move-result-object v10
    if-eqz v10, :eclat_native_done
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatNativeMotion:Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;
    if-nez v4, :eclat_native_motion_ready
    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;
    invoke-direct {v4}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;-><init>()V
    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatNativeMotion:Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;
    :eclat_native_motion_ready
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v5
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v6
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I
    move-result v7
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I
    move-result v8
    invoke-virtual/range {v4 .. v12}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->update(IIII[B[BII)V
    :eclat_native_done
    return-void
.end method

.method private final rebindEclatOamSlots([B)V
    .locals 8
    if-eqz p1, :eclat_rebind_done
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->rawLocation:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    if-eqz v6, :eclat_rebind_done
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v7
    shl-int/lit8 v7, v7, 0x8
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v6
    or-int/2addr v6, v7
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;
    if-eqz v0, :eclat_rebind_done
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
    :eclat_rebind_next
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :eclat_rebind_done
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I
    move-result v3
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getGraphicsId()I
    move-result v4
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z
    move-result v5
    invoke-static {p1, v6, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->currentSlot([BIIIZ)I
    move-result v3
    const/4 v4, -0x3
    if-eq v3, v4, :eclat_rebind_next
    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->setLiveOamSlot(I)V
    goto :eclat_rebind_next
    :eclat_rebind_done
    return-void
.end method

.method private final refreshEclatFrames()V
    .locals 3
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isEclat:Z
    if-eqz v0, :eclat_frames_unavailable
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->locationClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatOam:[B
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;
    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch;->refresh(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;[BLjava/util/List;)I
    :eclat_frames_unavailable
    return-void
.end method

.method private final pollLocation()V
    .locals 12

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isTreJohto:Z
    if-eqz v0, :tre_full_location_poll
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->rawLocation:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    if-eqz v0, :tre_full_location_poll
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treFastPollCount:I
    add-int/lit8 v0, v0, 0x1
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treFastPollCount:I
    and-int/lit8 v0, v0, 0x3
    if-eqz v0, :tre_full_location_poll
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->rawLocation:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    if-eqz v1, :tre_full_location_poll
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->updateTreNativeMotion(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V
    return-void
    :tre_full_location_poll

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isEclat:Z
    if-eqz v0, :eclat_full_location_poll
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->rawLocation:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    if-eqz v0, :eclat_fast_motion_done
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->updateEclatNativeMotion(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->updateEclatMotion(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Z
    move-result v1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->postInvalidate()V
    :eclat_fast_motion_done
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatFastPollCount:I
    add-int/lit8 v0, v0, 0x1
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatFastPollCount:I
    and-int/lit8 v0, v0, 0x3
    if-eqz v0, :eclat_full_location_poll
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->rawLocation:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    if-eqz v0, :eclat_full_location_poll
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->locationClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    const-wide/32 v2, 0x7000000
    const/16 v4, 0x400
    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B
    move-result-object v1
    if-eqz v1, :eclat_oam_read_failed
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatOam:[B
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->rebindEclatOamSlots([B)V
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->updateEclatNativeMotion(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->updateEclatMotion(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Z
    move-result v2
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/EclatOamSample;
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatMotionX:F
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatMotionY:F
    invoke-direct {v2, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/EclatOamSample;-><init>([BFF)V
    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatOamSample:Lcom/chimeragaming/pixelnavigator/ui/EclatOamSample;
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->postInvalidate()V
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->refreshEclatFrames()V
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->postInvalidate()V
    return-void
    :eclat_oam_read_failed
    :eclat_full_location_poll

    .line 452
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->isGame(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :monomyth_legacy_location
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->readLocation(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    goto :monomyth_location_ready
    :monomyth_legacy_location
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->readLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    move-result-object v0
    :monomyth_location_ready

    .line 453
    .local v0, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    if-nez v0, :cond_1

    .line 454
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    if-nez v1, :cond_0

    .line 455
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Start "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " in RetroArch and enable Network Commands"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->message:Ljava/lang/String;

    .line 456
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->postInvalidate()V

    .line 458
    :cond_0
    return-void

    .line 460
    :cond_1
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->rawLocation:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->rawLocation:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isTreJohto:Z
    if-eqz v1, :tre_full_motion_done
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->updateTreNativeMotion(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V
    :tre_full_motion_done

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->isEclat:Z
    if-eqz v1, :eclat_oam_poll_done
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->locationClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    const-wide/32 v2, 0x7000000
    const/16 v4, 0x400
    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B
    move-result-object v1
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatOam:[B
    if-eqz v1, :eclat_oam_poll_done
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->rebindEclatOamSlots([B)V
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->updateEclatNativeMotion(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->updateEclatMotion(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Z
    move-result v2
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/EclatOamSample;
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatMotionX:F
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatMotionY:F
    invoke-direct {v2, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/EclatOamSample;-><init>([BFF)V
    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatOamSample:Lcom/chimeragaming/pixelnavigator/ui/EclatOamSample;
    :eclat_oam_poll_done

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->gameplayStarted:Z
    if-eqz v1, :live_location_done
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->overworldPlayerDetected:Z
    if-eqz v1, :live_location_done
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    if-eqz v1, :live_location_done
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v2
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v3
    if-ne v2, v3, :live_location_done
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v2
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v3
    if-ne v2, v3, :live_location_done
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v1
    const-string v2, "pokemon_lazarus"
    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :eclat_live_event_check
    const-wide/32 v3, 0x2005648
    goto :live_event_reader_ready
    :eclat_live_event_check
    const-string v2, "pokemon_eclat_pourpre"
    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :live_location_done
    const-wide/32 v3, 0x2036e38
    :live_event_reader_ready
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;
    if-eqz v1, :live_location_done
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->locationClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    const/16 v5, 0x240
    invoke-virtual {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B
    move-result-object v2
    if-eqz v2, :live_location_done
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;
    invoke-virtual {v1, v2, v3, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->mergeActiveEventSprites([BLjava/util/List;Ljava/util/List;)Ljava/util/List;
    move-result-object v2
    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;
    :live_location_done

    .line 461
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->gameplayStarted:Z

    if-nez v1, :cond_2

    .line 462
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 463
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Waiting for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " gameplay"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->message:Ljava/lang/String;

    .line 465
    :cond_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v1
    const-string v2, "pokemon_eclat_pourpre"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :eclat_location_redraw
    if-eqz v6, :eclat_location_redraw
    invoke-virtual {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :eclat_location_redraw
    goto :eclat_location_redraw
    :eclat_location_redraw
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->redraw(Ljava/lang/Object;)V

    .line 466
    return-void
.end method

.method private final readLazarusLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .locals 3

    const-wide/32 v0, 0x3003664

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->readLocationFromSaveBlockPointer(J)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    move-result-object v2

    return-object v2
.end method

.method private final readLazarusParty(J)Ljava/util/List;
    .locals 12
    .param p1, "address"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
            ">;"
        }
    .end annotation

    .line 883
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySlotSize()I

    move-result v1

    const/4 v2, 0x6

    mul-int/2addr v1, v2

    invoke-virtual {v0, p1, p2, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 884
    .local v0, "bytes":[B
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 885
    .local v3, "result":Ljava/util/ArrayList;
    const/4 v4, 0x0

    .local v4, "slot":I
    :goto_0
    if-ge v4, v2, :cond_5

    .line 886
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySlotSize()I

    move-result v5

    mul-int/2addr v5, v4

    .line 887
    .local v5, "start":I
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySlotSize()I

    move-result v6

    add-int/2addr v6, v5

    invoke-static {v0, v5, v6}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v6

    .line 888
    .local v6, "record":[B
    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->inspectLazarusPartyRecord([B)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    move-result-object v7

    if-nez v7, :cond_1

    goto :goto_2

    .line 889
    .local v7, "pokemon":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    :cond_1
    const/16 v8, 0x54

    invoke-static {v6, v8}, Lkotlin/collections/ArraysKt;->getOrNull([BI)Ljava/lang/Byte;

    move-result-object v8

    const/4 v9, 0x0

    if-eqz v8, :cond_2

    invoke-virtual {v8}, Ljava/lang/Byte;->byteValue()B

    move-result v8

    and-int/lit16 v8, v8, 0xff

    goto :goto_1

    :cond_2
    move v8, v9

    .line 890
    .local v8, "level":I
    :goto_1
    const/4 v10, 0x1

    if-gt v10, v8, :cond_3

    const/16 v11, 0x65

    if-ge v8, v11, :cond_3

    move v9, v10

    :cond_3
    if-eqz v9, :cond_5

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->getSpeciesId()I

    move-result v10

    invoke-virtual {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;

    move-result-object v9

    if-nez v9, :cond_4

    goto :goto_2

    .line 891
    :cond_4
    move-object v9, v3

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 885
    .end local v5    # "start":I
    .end local v6    # "record":[B
    .end local v7    # "pokemon":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    .end local v8    # "level":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 893
    .end local v4    # "slot":I
    :cond_5
    :goto_2
    move-object v2, v3

    .line 1849
    .local v2, "it":Ljava/util/ArrayList;
    const/4 v4, 0x0

    .line 893
    .local v4, "$i$a$-takeIf-FireRedTrackingView$readLazarusParty$1":I
    move-object v5, v2

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    .end local v2    # "it":Ljava/util/ArrayList;
    .end local v4    # "$i$a$-takeIf-FireRedTrackingView$readLazarusParty$1":I
    if-nez v5, :cond_6

    move-object v1, v3

    :cond_6
    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method private final readLazarusPartyOrNull()Ljava/util/List;
    .locals 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
            ">;"
        }
    .end annotation

    .line 824
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v2, 0x3003664

    const/4 v4, 0x4

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-eqz v1, :lazarus_party_scan

    array-length v4, v1

    const/4 v5, 0x4

    if-lt v4, v5, :lazarus_party_scan

    const/4 v4, 0x0

    aget-byte v7, v1, v4

    and-int/lit16 v7, v7, 0xff

    const/4 v4, 0x1

    aget-byte v5, v1, v4

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v7, v5

    const/4 v4, 0x2

    aget-byte v5, v1, v4

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v7, v5

    const/4 v4, 0x3

    aget-byte v5, v1, v4

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x18

    or-int/2addr v7, v5

    int-to-long v2, v7

    const-wide/32 v5, 0x2000000

    cmp-long v4, v2, v5

    if-ltz v4, :lazarus_party_scan

    const-wide/32 v5, 0x2030000

    cmp-long v4, v2, v5

    if-gez v4, :lazarus_party_scan

    const-wide/16 v5, 0x238

    add-long/2addr v2, v5

    invoke-direct {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->readLazarusParty(J)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :lazarus_party_scan

    return-object v1

    :lazarus_party_scan
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->resolvedLazarusPartyAddress:Ljava/lang/Long;

    if-eqz v1, :cond_0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    .line 1849
    .local v1, "it":J
    const/4 v3, 0x0

    .line 824
    .local v3, "$i$a$-let-FireRedTrackingView$readLazarusPartyOrNull$1":I
    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->readLazarusParty(J)Ljava/util/List;

    move-result-object v4

    return-object v4

    .line 825
    .end local v1    # "it":J
    .end local v3    # "$i$a$-let-FireRedTrackingView$readLazarusPartyOrNull$1":I
    :cond_0
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lazarusPartyScanFinished:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    return-object v2

    .line 826
    :cond_1
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lazarusPartyScanFinished:Z

    .line 828
    const-wide/32 v3, 0x2000000

    .line 829
    .local v3, "address":J
    const/4 v5, 0x0

    new-array v6, v5, [B

    .line 830
    .local v6, "overlap":[B
    :goto_0
    const-wide/32 v7, 0x2040000

    cmp-long v7, v3, v7

    if-gez v7, :cond_14

    .line 831
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v8, 0x1000

    invoke-virtual {v7, v3, v4, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v7

    .line 832
    .local v7, "chunk":[B
    if-nez v7, :cond_2

    .line 833
    new-array v6, v5, [B

    .line 834
    int-to-long v8, v8

    add-long/2addr v3, v8

    .line 835
    goto :goto_0

    .line 837
    :cond_2
    invoke-static {v6, v7}, Lkotlin/collections/ArraysKt;->plus([B[B)[B

    move-result-object v8

    .line 838
    .local v8, "bytes":[B
    array-length v9, v6

    int-to-long v9, v9

    sub-long v9, v3, v9

    .line 843
    .local v9, "baseAddress":J
    const-wide/16 v11, 0x4

    const-wide/16 v13, 0x3

    and-long v15, v9, v13

    sub-long/2addr v11, v15

    and-long/2addr v11, v13

    long-to-int v11, v11

    .line 844
    .local v11, "firstOffset":I
    array-length v12, v8

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySlotSize()I

    move-result v13

    sub-int/2addr v12, v13

    move v13, v11

    .local v13, "offset":I
    const/4 v14, 0x4

    invoke-static {v11, v12, v14}, Lkotlin/internal/ProgressionUtilKt;->getProgressionLastElement(III)I

    move-result v12

    if-gt v13, v12, :cond_12

    .line 845
    :goto_1
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySlotSize()I

    move-result v15

    add-int/2addr v15, v13

    invoke-static {v8, v13, v15}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v15

    .line 846
    .local v15, "record":[B
    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->inspectLazarusPartyRecord([B)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    move-result-object v16

    if-nez v16, :cond_3

    move-object/from16 v17, v6

    goto/16 :goto_8

    .line 849
    .local v16, "pokemon":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    :cond_3
    const/16 v2, 0x54

    invoke-static {v15, v2}, Lkotlin/collections/ArraysKt;->getOrNull([BI)Ljava/lang/Byte;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    goto :goto_2

    :cond_4
    move v2, v5

    .line 850
    .local v2, "level":I
    :goto_2
    if-gt v1, v2, :cond_5

    const/16 v5, 0x65

    if-ge v2, v5, :cond_5

    move v5, v1

    goto :goto_3

    :cond_5
    const/4 v5, 0x0

    :goto_3
    if-eqz v5, :cond_10

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->getSpeciesId()I

    move-result v1

    invoke-virtual {v5, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;

    move-result-object v1

    if-nez v1, :cond_6

    move-object/from16 v17, v6

    goto/16 :goto_8

    .line 851
    :cond_6
    move-object v5, v15

    .end local v15    # "record":[B
    .local v5, "record":[B
    int-to-long v14, v13

    add-long/2addr v14, v9

    .line 855
    .local v14, "resolved":J
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->getSpeciesId()I

    move-result v1

    move/from16 v18, v2

    .end local v2    # "level":I
    .local v18, "level":I
    const/16 v2, 0x290

    if-ne v1, v2, :cond_7

    .line 856
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->resolvedLazarusPartyAddress:Ljava/lang/Long;

    .line 857
    invoke-direct {v0, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->readLazarusParty(J)Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 862
    :cond_7
    nop

    .line 863
    nop

    .line 862
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    move-object/from16 v19, v5

    move-object/from16 v17, v6

    const/4 v2, 0x4

    .end local v5    # "record":[B
    .end local v6    # "overlap":[B
    .local v17, "overlap":[B
    .local v19, "record":[B
    int-to-long v5, v2

    sub-long v5, v14, v5

    const/4 v2, 0x1

    invoke-virtual {v1, v5, v6, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    .line 863
    if-eqz v1, :cond_11

    .line 862
    nop

    .line 863
    invoke-static {v1}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v1

    if-eqz v1, :cond_11

    .line 862
    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 863
    nop

    .line 862
    nop

    .line 863
    and-int/lit16 v1, v1, 0xff

    .line 862
    nop

    .line 864
    .local v1, "count":I
    const/4 v2, 0x1

    if-gt v2, v1, :cond_8

    const/4 v2, 0x7

    if-ge v1, v2, :cond_8

    const/4 v2, 0x1

    goto :goto_4

    :cond_8
    const/4 v2, 0x0

    :goto_4
    if-eqz v2, :cond_f

    .line 865
    invoke-direct {v0, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->readLazarusParty(J)Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_9

    goto/16 :goto_8

    .line 866
    .local v2, "candidateParty":Ljava/util/List;
    :cond_9
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ne v5, v1, :cond_e

    .line 871
    move-object v5, v2

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$none$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1867
    .local v6, "$i$f$none":I
    move/from16 v20, v1

    .end local v1    # "count":I
    .local v20, "count":I
    instance-of v1, v5, Ljava/util/Collection;

    if-eqz v1, :cond_a

    move-object v1, v5

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 v1, 0x1

    goto :goto_7

    .line 1868
    :cond_a
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    .local v21, "element$iv":Ljava/lang/Object;
    move-object/from16 v22, v21

    check-cast v22, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    .local v22, "it":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    const/16 v23, 0x0

    .line 871
    .local v23, "$i$a$-none-FireRedTrackingView$readLazarusPartyOrNull$2":I
    move-object/from16 v24, v1

    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->getSpeciesId()I

    move-result v1

    move-object/from16 v25, v5

    const/16 v5, 0x290

    .end local v5    # "$this$none$iv":Ljava/lang/Iterable;
    .local v25, "$this$none$iv":Ljava/lang/Iterable;
    if-ne v1, v5, :cond_b

    const/4 v1, 0x1

    goto :goto_6

    :cond_b
    const/4 v1, 0x0

    .line 1868
    .end local v22    # "it":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    .end local v23    # "$i$a$-none-FireRedTrackingView$readLazarusPartyOrNull$2":I
    :goto_6
    if-eqz v1, :cond_c

    const/4 v1, 0x0

    goto :goto_7

    :cond_c
    move-object/from16 v1, v24

    move-object/from16 v5, v25

    goto :goto_5

    .line 1869
    .end local v21    # "element$iv":Ljava/lang/Object;
    .end local v25    # "$this$none$iv":Ljava/lang/Iterable;
    .restart local v5    # "$this$none$iv":Ljava/lang/Iterable;
    :cond_d
    move-object/from16 v25, v5

    .end local v5    # "$this$none$iv":Ljava/lang/Iterable;
    .restart local v25    # "$this$none$iv":Ljava/lang/Iterable;
    const/4 v1, 0x1

    .line 871
    .end local v6    # "$i$f$none":I
    .end local v25    # "$this$none$iv":Ljava/lang/Iterable;
    :goto_7
    if-nez v1, :cond_11

    .line 872
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->resolvedLazarusPartyAddress:Ljava/lang/Long;

    .line 873
    return-object v2

    .line 866
    .end local v20    # "count":I
    .restart local v1    # "count":I
    :cond_e
    move/from16 v20, v1

    .end local v1    # "count":I
    .restart local v20    # "count":I
    goto :goto_8

    .line 864
    .end local v2    # "candidateParty":Ljava/util/List;
    .end local v20    # "count":I
    .restart local v1    # "count":I
    :cond_f
    move/from16 v20, v1

    .end local v1    # "count":I
    .restart local v20    # "count":I
    goto :goto_8

    .line 850
    .end local v14    # "resolved":J
    .end local v17    # "overlap":[B
    .end local v18    # "level":I
    .end local v19    # "record":[B
    .end local v20    # "count":I
    .local v2, "level":I
    .local v6, "overlap":[B
    .restart local v15    # "record":[B
    :cond_10
    move/from16 v18, v2

    move-object/from16 v17, v6

    move-object/from16 v19, v15

    .line 844
    .end local v2    # "level":I
    .end local v6    # "overlap":[B
    .end local v15    # "record":[B
    .end local v16    # "pokemon":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    .restart local v17    # "overlap":[B
    :cond_11
    :goto_8
    if-eq v13, v12, :cond_13

    add-int/lit8 v13, v13, 0x4

    move-object/from16 v6, v17

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v5, 0x0

    const/4 v14, 0x4

    goto/16 :goto_1

    .end local v17    # "overlap":[B
    .restart local v6    # "overlap":[B
    :cond_12
    move-object/from16 v17, v6

    .line 875
    .end local v6    # "overlap":[B
    .end local v13    # "offset":I
    .restart local v17    # "overlap":[B
    :cond_13
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySlotSize()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-static {v8, v1}, Lkotlin/collections/ArraysKt;->takeLast([BI)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toByteArray(Ljava/util/Collection;)[B

    move-result-object v6

    .line 876
    .end local v17    # "overlap":[B
    .restart local v6    # "overlap":[B
    array-length v1, v7

    int-to-long v12, v1

    add-long/2addr v3, v12

    move v1, v2

    const/4 v2, 0x0

    const/4 v5, 0x0

    .end local v7    # "chunk":[B
    .end local v8    # "bytes":[B
    .end local v9    # "baseAddress":J
    .end local v11    # "firstOffset":I
    goto/16 :goto_0

    .line 878
    :cond_14
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lazarusPartyScanFinished:Z

    .line 879
    const/4 v1, 0x0

    return-object v1
.end method

.method private final readLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .locals 19

    .line 712
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pokemon_lazarus"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 713
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->readLazarusLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1849
    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    const/4 v2, 0x0

    .line 713
    .local v2, "$i$a$-let-FireRedTrackingView$readLocation$1":I
    return-object v1

    .line 715
    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .end local v2    # "$i$a$-let-FireRedTrackingView$readLocation$1":I
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPreferSaveBlockLocation()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->readLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    move-result-object v1

    return-object v1

    .line 716
    :cond_1
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPlayerObjectAddress()Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 717
    .local v1, "address":J
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->locationClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v4, 0x20

    invoke-virtual {v3, v1, v2, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v3

    const/4 v4, 0x0

    if-nez v3, :cond_2

    return-object v4

    .line 719
    .local v3, "bytes":[B
    :cond_2
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPlayerObjectMapNumberOffset()I

    move-result v5

    const/4 v6, 0x1

    add-int/2addr v5, v6

    .line 720
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPlayerObjectMapGroupOffset()I

    move-result v7

    add-int/2addr v7, v6

    .line 721
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPlayerObjectXOffset()I

    move-result v8

    add-int/lit8 v8, v8, 0x2

    .line 720
    nop

    .line 722
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPlayerObjectYOffset()I

    move-result v9

    add-int/lit8 v9, v9, 0x2

    filled-new-array {v7, v8, v9}, [I

    move-result-object v7

    .line 720
    nop

    .line 718
    invoke-static {v5, v7}, Lkotlin/comparisons/ComparisonsKt;->maxOf(I[I)I

    move-result v5

    .line 724
    .local v5, "requiredSize":I
    array-length v7, v3

    if-ge v7, v5, :cond_3

    return-object v4

    .line 725
    :cond_3
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPlayerObjectXOffset()I

    move-result v7

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u16([BI)I

    move-result v7

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPlayerCoordinateAdjustment()I

    move-result v8

    add-int/2addr v7, v8

    .line 726
    .local v7, "x":I
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPlayerObjectYOffset()I

    move-result v8

    invoke-static {v3, v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u16([BI)I

    move-result v8

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPlayerCoordinateAdjustment()I

    move-result v9

    add-int/2addr v8, v9

    .line 727
    .local v8, "y":I
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPlayerObjectMapNumberOffset()I

    move-result v9

    aget-byte v9, v3, v9

    and-int/lit16 v15, v9, 0xff

    .line 728
    .local v15, "mapNumber":I
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPlayerObjectMapGroupOffset()I

    move-result v9

    aget-byte v9, v3, v9

    and-int/lit16 v14, v9, 0xff

    .line 732
    .local v14, "mapGroup":I
    const/16 v9, 0x400

    const/4 v10, 0x0

    if-ltz v7, :cond_4

    if-ge v7, v9, :cond_4

    move v11, v6

    goto :goto_0

    :cond_4
    move v11, v10

    :goto_0
    if-eqz v11, :cond_7

    if-ltz v8, :cond_5

    if-ge v8, v9, :cond_5

    goto :goto_1

    :cond_5
    move v6, v10

    :goto_1
    if-nez v6, :cond_6

    move/from16 v18, v14

    move/from16 v17, v15

    goto :goto_2

    .line 733
    :cond_6
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    const/16 v6, 0x10

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v9, v4

    move v10, v7

    move v11, v8

    move v12, v14

    move v13, v15

    move/from16 v18, v14

    .end local v14    # "mapGroup":I
    .local v18, "mapGroup":I
    move-object/from16 v14, v17

    move/from16 v17, v15

    .end local v15    # "mapNumber":I
    .local v17, "mapNumber":I
    move v15, v6

    invoke-direct/range {v9 .. v16}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;-><init>(IIIILjava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v4

    .line 732
    .end local v17    # "mapNumber":I
    .end local v18    # "mapGroup":I
    .restart local v14    # "mapGroup":I
    .restart local v15    # "mapNumber":I
    :cond_7
    move/from16 v18, v14

    move/from16 v17, v15

    .end local v14    # "mapGroup":I
    .end local v15    # "mapNumber":I
    .restart local v17    # "mapNumber":I
    .restart local v18    # "mapGroup":I
    :goto_2
    return-object v4

    .line 716
    .end local v1    # "address":J
    .end local v3    # "bytes":[B
    .end local v5    # "requiredSize":I
    .end local v7    # "x":I
    .end local v8    # "y":I
    .end local v17    # "mapNumber":I
    .end local v18    # "mapGroup":I
    :cond_8
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->readLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    move-result-object v1

    return-object v1
.end method

.method private final readLocationFromSaveBlockPointer(J)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .locals 21
    .param p1, "pointerAddress"    # J

    .line 782
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->locationClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v2, 0x4

    move-wide/from16 v3, p1

    invoke-virtual {v1, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    const/4 v5, 0x0

    if-nez v1, :cond_0

    return-object v5

    .line 783
    .local v1, "pointerBytes":[B
    :cond_0
    array-length v6, v1

    if-ge v6, v2, :cond_1

    return-object v5

    .line 784
    :cond_1
    const/4 v6, 0x0

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u32([BI)J

    move-result-wide v7

    .line 785
    .local v7, "pointer":J
    const-wide/32 v9, 0x2000000

    cmp-long v9, v9, v7

    const/4 v10, 0x1

    if-gtz v9, :cond_2

    const-wide/32 v11, 0x2040000

    cmp-long v9, v7, v11

    if-gez v9, :cond_2

    move v9, v10

    goto :goto_0

    :cond_2
    move v9, v6

    :goto_0
    if-nez v9, :cond_3

    return-object v5

    .line 786
    :cond_3
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->locationClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v11, 0x6

    invoke-virtual {v9, v7, v8, v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v9

    if-nez v9, :cond_4

    return-object v5

    .line 787
    .local v9, "values":[B
    :cond_4
    array-length v12, v9

    if-ge v12, v11, :cond_5

    return-object v5

    .line 788
    :cond_5
    invoke-static {v9, v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u16([BI)I

    move-result v11

    .line 789
    .local v11, "x":I
    const/4 v12, 0x2

    invoke-static {v9, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u16([BI)I

    move-result v12

    .line 792
    .local v12, "y":I
    const/16 v13, 0x400

    if-gt v10, v11, :cond_6

    if-ge v11, v13, :cond_6

    move v14, v10

    goto :goto_1

    :cond_6
    move v14, v6

    :goto_1
    if-eqz v14, :cond_9

    if-gt v10, v12, :cond_7

    if-ge v12, v13, :cond_7

    move v6, v10

    :cond_7
    if-nez v6, :cond_8

    goto :goto_2

    .line 793
    :cond_8
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 794
    nop

    .line 795
    nop

    .line 796
    aget-byte v2, v9, v2

    and-int/lit16 v2, v2, 0xff

    .line 797
    const/4 v6, 0x5

    aget-byte v6, v9, v6

    and-int/lit16 v6, v6, 0xff

    .line 793
    const/16 v19, 0x10

    const/16 v20, 0x0

    const/16 v18, 0x0

    move-object v13, v5

    move v14, v11

    move v15, v12

    move/from16 v16, v2

    move/from16 v17, v6

    invoke-direct/range {v13 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;-><init>(IIIILjava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v5

    .line 792
    :cond_9
    :goto_2
    return-object v5
.end method

.method private final readSaveBackedPartyOrNull()Ljava/util/List;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
            ">;"
        }
    .end annotation

    .line 804
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySaveCountOffset()Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 805
    .local v3, "countOffset":J
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySaveOffset()Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    .line 806
    .local v5, "partyOffset":J
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v7

    const/4 v9, 0x4

    invoke-virtual {v1, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-nez v1, :cond_0

    return-object v2

    .line 807
    .local v1, "pointerBytes":[B
    :cond_0
    array-length v7, v1

    if-ge v7, v9, :cond_1

    return-object v2

    .line 808
    :cond_1
    const/4 v7, 0x0

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u32([BI)J

    move-result-wide v8

    .line 809
    .local v8, "saveBlock":J
    const-wide/32 v10, 0x2000000

    cmp-long v10, v10, v8

    if-gtz v10, :cond_2

    const-wide/32 v10, 0x2040000

    cmp-long v10, v8, v10

    if-gez v10, :cond_2

    const/4 v7, 0x1

    :cond_2
    if-nez v7, :cond_3

    return-object v2

    .line 810
    :cond_3
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    .line 811
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 812
    add-long v12, v8, v3

    .line 813
    add-long v14, v8, v5

    .line 814
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartySlotSize()I

    move-result v16

    .line 815
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyFormat()Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    move-result-object v17

    .line 816
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getPartyChecksumRequired()Z

    move-result v18

    .line 810
    move-object v10, v2

    invoke-direct/range {v10 .. v18}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;Z)V

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v7
    iput-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->gameId:Ljava/lang/String;

    .line 817
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->readPartyOrNull()Ljava/util/List;

    move-result-object v2

    .line 810
    return-object v2

    .line 805
    .end local v1    # "pointerBytes":[B
    .end local v5    # "partyOffset":J
    .end local v8    # "saveBlock":J
    :cond_4
    return-object v2

    .line 804
    .end local v3    # "countOffset":J
    :cond_5
    return-object v2
.end method

.method private final refreshLiveBackgroundPalette()V
    .locals 20

    .line 1025
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPaletteRefs:[B

    if-nez v1, :cond_0

    return-void

    .line 1026
    .local v1, "refs":[B
    :cond_0
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-nez v2, :cond_1

    return-void

    .line 1027
    .local v2, "map":Landroid/graphics/Bitmap;
    :cond_1
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->loadedMapPath:Ljava/lang/String;

    if-nez v3, :cond_2

    return-void

    .line 1028
    .local v3, "path":Ljava/lang/String;
    :cond_2
    array-length v4, v1

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    mul-int/2addr v5, v6

    if-eq v4, v5, :cond_3

    return-void

    .line 1029
    :cond_3
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v5, 0x5000000

    const/16 v7, 0x200

    invoke-virtual {v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v4

    .line 1030
    if-eqz v4, :cond_b

    .line 1029
    nop

    .line 1030
    move-object v5, v4

    .line 1849
    .local v5, "it":[B
    const/4 v6, 0x0

    .line 1030
    .local v6, "$i$a$-takeIf-FireRedTrackingView$refreshLiveBackgroundPalette$rawPalette$1":I
    array-length v8, v5

    const/4 v9, 0x0

    if-ne v8, v7, :cond_4

    const/4 v7, 0x1

    goto :goto_0

    :cond_4
    move v7, v9

    .end local v5    # "it":[B
    .end local v6    # "$i$a$-takeIf-FireRedTrackingView$refreshLiveBackgroundPalette$rawPalette$1":I
    :goto_0
    if-eqz v7, :cond_5

    goto :goto_1

    :cond_5
    const/4 v4, 0x0

    .line 1029
    :goto_1
    if-eqz v4, :cond_b

    .line 1031
    .local v4, "rawPalette":[B
    invoke-static {v4}, Ljava/util/Arrays;->hashCode([B)I

    move-result v5

    .line 1032
    .local v5, "signature":I
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->liveMapPaletteSignature:Ljava/lang/Integer;

    if-nez v6, :cond_6

    goto :goto_2

    :cond_6
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ne v5, v6, :cond_7

    return-void

    .line 1034
    :cond_7
    :goto_2
    const/16 v6, 0x100

    new-array v7, v6, [I

    move v8, v9

    :goto_3
    if-ge v8, v6, :cond_8

    .line 1035
    mul-int/lit8 v10, v8, 0x2

    .line 1036
    .local v10, "offset":I
    aget-byte v11, v4, v10

    and-int/lit16 v11, v11, 0xff

    .line 1037
    add-int/lit8 v12, v10, 0x1

    aget-byte v12, v4, v12

    and-int/lit16 v12, v12, 0xff

    shl-int/lit8 v12, v12, 0x8

    .line 1036
    or-int/2addr v11, v12

    .line 1038
    .local v11, "value":I
    and-int/lit8 v12, v11, 0x1f

    .line 1039
    .local v12, "red5":I
    ushr-int/lit8 v13, v11, 0x5

    and-int/lit8 v13, v13, 0x1f

    .line 1040
    .local v13, "green5":I
    ushr-int/lit8 v14, v11, 0xa

    and-int/lit8 v14, v14, 0x1f

    .line 1041
    .local v14, "blue5":I
    shl-int/lit8 v15, v12, 0x3

    ushr-int/lit8 v16, v12, 0x2

    or-int v15, v15, v16

    .line 1042
    .local v15, "red":I
    shl-int/lit8 v16, v13, 0x3

    ushr-int/lit8 v17, v13, 0x2

    or-int v16, v16, v17

    .line 1043
    .local v16, "green":I
    shl-int/lit8 v17, v14, 0x3

    ushr-int/lit8 v18, v14, 0x2

    or-int v17, v17, v18

    .line 1044
    .local v17, "blue":I
    shl-int/lit8 v18, v15, 0x10

    const/high16 v19, -0x1000000

    or-int v18, v18, v19

    shl-int/lit8 v19, v16, 0x8

    or-int v18, v18, v19

    or-int v10, v18, v17

    .end local v10    # "offset":I
    .end local v11    # "value":I
    .end local v12    # "red5":I
    .end local v13    # "green5":I
    .end local v14    # "blue5":I
    .end local v15    # "red":I
    .end local v16    # "green":I
    .end local v17    # "blue":I
    aput v10, v7, v8

    .line 1034
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_8
    move-object v6, v7

    .line 1046
    .local v6, "colors":[I
    array-length v7, v1

    new-array v8, v7, [I

    :goto_4
    if-ge v9, v7, :cond_9

    aget-byte v10, v1, v9

    and-int/lit16 v10, v10, 0xff

    aget v10, v6, v10

    aput v10, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_9
    move-object v7, v8

    .line 1047
    .local v7, "pixels":[I
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v8, v9, v10}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v8

    const-string v9, "createBitmap(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1048
    .local v8, "tinted":Landroid/graphics/Bitmap;
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iput-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->liveMapPaletteSignature:Ljava/lang/Integer;

    .line 1049
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda13;

    invoke-direct {v9, v0, v8, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda13;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Landroid/graphics/Bitmap;Ljava/lang/String;[B)V

    invoke-virtual {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->post(Ljava/lang/Runnable;)Z

    move-result v9

    if-nez v9, :cond_a

    .line 1063
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V

    .line 1065
    :cond_a
    return-void

    .line 1030
    .end local v4    # "rawPalette":[B
    .end local v5    # "signature":I
    .end local v6    # "colors":[I
    .end local v7    # "pixels":[I
    .end local v8    # "tinted":Landroid/graphics/Bitmap;
    :cond_b
    return-void
.end method

.method private static final refreshLiveBackgroundPalette$lambda$72(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Landroid/graphics/Bitmap;Ljava/lang/String;[B)V
    .locals 5
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .param p1, "$tinted"    # Landroid/graphics/Bitmap;
    .param p2, "$path"    # Ljava/lang/String;
    .param p3, "$refs"    # [B

    .line 1050
    const/4 v0, 0x0

    .line 1051
    .local v0, "accepted":Z
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 1052
    .local v2, "$i$a$-synchronized-FireRedTrackingView$refreshLiveBackgroundPalette$1$1":I
    :try_start_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->loadedMapPath:Ljava/lang/String;

    invoke-static {v3, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPaletteRefs:[B

    if-ne v3, p3, :cond_0

    .line 1053
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 1054
    .local v3, "previous":Landroid/graphics/Bitmap;
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 1055
    const/4 v0, 0x1

    .line 1056
    if-eqz v3, :cond_0

    if-eq v3, p1, :cond_0

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 1058
    .end local v3    # "previous":Landroid/graphics/Bitmap;
    :cond_0
    nop

    .end local v2    # "$i$a$-synchronized-FireRedTrackingView$refreshLiveBackgroundPalette$1$1":I
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1051
    monitor-exit v1

    .line 1059
    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1060
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->invalidate()V

    .line 1061
    return-void

    .line 1051
    :catchall_0
    move-exception v2

    monitor-exit v1

    throw v2
.end method

.method private final resetMapViewport()V
    .locals 1

    .line 1681
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->defaultMapZoom()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapZoom:F

    .line 1682
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPanX:F

    .line 1683
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPanY:F

    .line 1684
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 1685
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->invalidate()V

    .line 1686
    return-void
.end method

.method private final restoreObjectFromBase(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;FFF)V
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "baseMap"    # Landroid/graphics/Bitmap;
    .param p3, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    .param p4, "mapLeft"    # F
    .param p5, "mapTop"    # F
    .param p6, "scale"    # F

    .line 1459
    new-instance v0, Landroid/graphics/Rect;

    .line 1460
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getX()I

    move-result v1

    mul-int/lit8 v1, v1, 0x10

    .line 1461
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getY()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    mul-int/lit8 v2, v2, 0x10

    .line 1462
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getX()I

    move-result v3

    mul-int/lit8 v3, v3, 0x10

    add-int/lit8 v3, v3, 0x10

    .line 1463
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->getY()I

    move-result v4

    mul-int/lit8 v4, v4, 0x10

    add-int/lit8 v4, v4, 0x10

    .line 1459
    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1465
    .local v0, "source":Landroid/graphics/Rect;
    iget v1, v0, Landroid/graphics/Rect;->left:I

    if-ltz v1, :cond_1

    iget v1, v0, Landroid/graphics/Rect;->top:I

    if-ltz v1, :cond_1

    iget v1, v0, Landroid/graphics/Rect;->right:I

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-gt v1, v2, :cond_1

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-le v1, v2, :cond_0

    goto :goto_0

    .line 1466
    :cond_0
    nop

    .line 1467
    nop

    .line 1468
    nop

    .line 1469
    new-instance v1, Landroid/graphics/RectF;

    .line 1470
    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    mul-float/2addr v2, p6

    add-float/2addr v2, p4

    .line 1471
    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    mul-float/2addr v3, p6

    add-float/2addr v3, p5

    .line 1472
    iget v4, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    mul-float/2addr v4, p6

    add-float/2addr v4, p4

    .line 1473
    iget v5, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v5

    mul-float/2addr v5, p6

    add-float/2addr v5, p5

    .line 1469
    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1475
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    .line 1466
    invoke-virtual {p1, p2, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1477
    return-void

    .line 1465
    :cond_1
    :goto_0
    return-void
.end method

.method private final restoreTileFromBase(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IIFFF)V
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "baseMap"    # Landroid/graphics/Bitmap;
    .param p3, "x"    # I
    .param p4, "y"    # I
    .param p5, "mapLeft"    # F
    .param p6, "mapTop"    # F
    .param p7, "scale"    # F

    .line 1488
    new-instance v0, Landroid/graphics/Rect;

    mul-int/lit8 v1, p3, 0x10

    mul-int/lit8 v2, p4, 0x10

    mul-int/lit8 v3, p3, 0x10

    add-int/lit8 v3, v3, 0x10

    mul-int/lit8 v4, p4, 0x10

    add-int/lit8 v4, v4, 0x10

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1489
    .local v0, "source":Landroid/graphics/Rect;
    iget v1, v0, Landroid/graphics/Rect;->left:I

    if-ltz v1, :cond_1

    iget v1, v0, Landroid/graphics/Rect;->top:I

    if-ltz v1, :cond_1

    iget v1, v0, Landroid/graphics/Rect;->right:I

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-gt v1, v2, :cond_1

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-le v1, v2, :cond_0

    goto :goto_0

    .line 1490
    :cond_0
    nop

    .line 1491
    nop

    .line 1492
    nop

    .line 1493
    new-instance v1, Landroid/graphics/RectF;

    .line 1494
    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    mul-float/2addr v2, p7

    add-float/2addr v2, p5

    .line 1495
    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    mul-float/2addr v3, p7

    add-float/2addr v3, p6

    .line 1496
    iget v4, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    mul-float/2addr v4, p7

    add-float/2addr v4, p5

    .line 1497
    iget v5, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v5

    mul-float/2addr v5, p7

    add-float/2addr v5, p6

    .line 1493
    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1499
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    .line 1490
    invoke-virtual {p1, p2, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1501
    return-void

    .line 1489
    :cond_1
    :goto_0
    return-void
.end method

.method private static final sceneReader$lambda$1(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;I)Landroid/graphics/Bitmap;
    .locals 2
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .param p1, "graphicsId"    # I

    .line 105
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mariomon"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 106
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mariomonStaticGraphicsId(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprite(I)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    .line 107
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprite(I)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private static final sceneReader$lambda$2(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;II)Landroid/graphics/Bitmap;
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
    .param p1, "graphicsId"    # I
    .param p2, "facingDirection"    # I

    .line 113
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprite(II)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private static final shinyStarterPoller$lambda$10$lambda$9(Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;Z)Lkotlin/Unit;
    .locals 1
    .param p0, "$enforcer"    # Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;
    .param p1, "enabled"    # Z

    .line 162
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;->poll(Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final shinyStarterPoller$lambda$12$lambda$11(Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;Z)Lkotlin/Unit;
    .locals 1
    .param p0, "$enforcer"    # Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;
    .param p1, "enabled"    # Z

    .line 169
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcer;->poll(Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final shinyStarterPoller$lambda$14$lambda$13(Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer;Z)Lkotlin/Unit;
    .locals 1
    .param p0, "$enforcer"    # Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer;
    .param p1, "enabled"    # Z

    .line 171
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer;->poll(Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final shinyStarterPoller$lambda$16$lambda$15(Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;Z)Lkotlin/Unit;
    .locals 1
    .param p0, "$enforcer"    # Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;
    .param p1, "enabled"    # Z

    .line 178
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->poll(Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final shinyStarterPoller$lambda$6$lambda$5(Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;Z)Lkotlin/Unit;
    .locals 1
    .param p0, "$enforcer"    # Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;
    .param p1, "enabled"    # Z

    .line 150
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->poll(Z)V

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->pollTreGiftSentret(Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final shinyStarterPoller$lambda$8$lambda$7(Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;Z)Lkotlin/Unit;
    .locals 1
    .param p0, "$enforcer"    # Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;
    .param p1, "enabled"    # Z

    .line 156
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->poll(Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private final sp(F)F
    .locals 1
    .param p1, "value"    # F

    .line 1808
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float/2addr v0, p1

    return v0
.end method


# virtual methods
.method public final hasDetectedGame()Z
    .locals 1

    .line 1764
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 27

    .line 1689
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 1690
    .local v1, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->currentUnclaimedMapItems()Ljava/util/List;

    move-result-object v2

    .line 1691
    .local v2, "visibleItems":Ljava/util/List;
    sget-object v3, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 1692
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "getContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1693
    nop

    .line 1694
    nop

    .line 1691
    const-string v6, "show_pickup_items"

    const/4 v7, 0x1

    invoke-virtual {v3, v4, v6, v7}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    .line 1696
    .local v3, "showPickups":Z
    sget-object v4, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 1697
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1698
    nop

    .line 1699
    nop

    .line 1696
    const-string v5, "show_hidden_items"

    invoke-virtual {v4, v6, v5, v7}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v4

    .line 1701
    .local v4, "showHidden":Z
    nop

    .line 1702
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->message:Ljava/lang/String;

    .line 1703
    if-eqz v1, :cond_0

    .line 1849
    move-object v6, v1

    .local v6, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    const/4 v8, 0x0

    .line 1703
    .local v8, "$i$a$-let-FireRedTrackingView$hudTelemetry$1":I
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v10

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v11

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v12

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Map "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v14, ":"

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "   X "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "   Y "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .end local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .end local v8    # "$i$a$-let-FireRedTrackingView$hudTelemetry$1":I
    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    if-nez v6, :cond_1

    const-string v6, ""

    :cond_1
    move-object v10, v6

    .line 1705
    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/String;

    .line 1706
    nop

    .line 1705
    move-object v8, v2

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 1922
    .local v11, "$i$f$count":I
    instance-of v12, v8, Ljava/util/Collection;

    const/4 v13, 0x0

    if-eqz v12, :cond_2

    move-object v12, v8

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_2

    move v12, v13

    goto :goto_4

    .line 1923
    :cond_2
    const/4 v12, 0x0

    .line 1924
    .local v12, "count$iv":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_1
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_7

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .local v15, "element$iv":Ljava/lang/Object;
    move-object/from16 v16, v15

    check-cast v16, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    .local v16, "it":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    const/16 v17, 0x0

    .line 1705
    .local v17, "$i$a$-count-FireRedTrackingView$hudTelemetry$2":I
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getKind()Ljava/lang/String;

    move-result-object v5

    const-string v7, "pickup"

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getKind()Ljava/lang/String;

    move-result-object v5

    const-string v7, "painted"

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_2

    :cond_3
    move v5, v13

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v5, 0x1

    .line 1924
    .end local v16    # "it":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    .end local v17    # "$i$a$-count-FireRedTrackingView$hudTelemetry$2":I
    :goto_3
    if-eqz v5, :cond_6

    add-int/lit8 v12, v12, 0x1

    if-gez v12, :cond_5

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    .end local v15    # "element$iv":Ljava/lang/Object;
    :cond_5
    const/4 v7, 0x1

    goto :goto_1

    .restart local v15    # "element$iv":Ljava/lang/Object;
    :cond_6
    const/4 v7, 0x1

    goto :goto_1

    .line 1925
    .end local v15    # "element$iv":Ljava/lang/Object;
    :cond_7
    nop

    .line 1705
    .end local v8    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$count":I
    .end local v12    # "count$iv":I
    :goto_4
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 1706
    move-object v7, v5

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 1849
    nop

    .local v7, "it":I
    const/4 v8, 0x0

    .line 1706
    .local v8, "$i$a$-takeIf-FireRedTrackingView$hudTelemetry$3":I
    if-eqz v3, :cond_8

    if-lez v7, :cond_8

    const/4 v7, 0x1

    goto :goto_5

    :cond_8
    move v7, v13

    .end local v7    # "it":I
    .end local v8    # "$i$a$-takeIf-FireRedTrackingView$hudTelemetry$3":I
    :goto_5
    if-eqz v7, :cond_9

    goto :goto_6

    :cond_9
    const/4 v5, 0x0

    :goto_6
    if-eqz v5, :cond_a

    .line 1705
    nop

    .line 1706
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 1849
    nop

    .local v5, "it":I
    const/4 v7, 0x0

    .line 1706
    .local v7, "$i$a$-let-FireRedTrackingView$hudTelemetry$4":I
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, " Field"

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .end local v5    # "it":I
    .end local v7    # "$i$a$-let-FireRedTrackingView$hudTelemetry$4":I
    goto :goto_7

    :cond_a
    const/4 v5, 0x0

    :goto_7
    aput-object v5, v6, v13

    .line 1705
    nop

    .line 1708
    nop

    .line 1707
    move-object v5, v2

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1926
    .local v7, "$i$f$count":I
    instance-of v8, v5, Ljava/util/Collection;

    if-eqz v8, :cond_b

    move-object v8, v5

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_b

    move-object/from16 v17, v1

    move v8, v13

    goto :goto_9

    .line 1927
    :cond_b
    const/4 v8, 0x0

    .line 1928
    .local v8, "count$iv":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_8
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_e

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv":Ljava/lang/Object;
    move-object v14, v12

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    .local v14, "it":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    const/4 v15, 0x0

    .line 1707
    .local v15, "$i$a$-count-FireRedTrackingView$hudTelemetry$5":I
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getKind()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v17, v1

    .end local v1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .local v17, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    const-string v1, "hidden"

    invoke-static {v13, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    .line 1928
    .end local v14    # "it":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    .end local v15    # "$i$a$-count-FireRedTrackingView$hudTelemetry$5":I
    if-eqz v1, :cond_d

    add-int/lit8 v8, v8, 0x1

    if-gez v8, :cond_c

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    .end local v12    # "element$iv":Ljava/lang/Object;
    :cond_c
    move-object/from16 v1, v17

    const/4 v13, 0x0

    goto :goto_8

    .restart local v12    # "element$iv":Ljava/lang/Object;
    :cond_d
    move-object/from16 v1, v17

    const/4 v13, 0x0

    goto :goto_8

    .line 1929
    .end local v12    # "element$iv":Ljava/lang/Object;
    .end local v17    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local v1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :cond_e
    move-object/from16 v17, v1

    .line 1707
    .end local v1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .end local v5    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$count":I
    .end local v8    # "count$iv":I
    .restart local v17    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    :goto_9
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1708
    move-object v5, v1

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 1849
    nop

    .local v5, "it":I
    const/4 v7, 0x0

    .line 1708
    .local v7, "$i$a$-takeIf-FireRedTrackingView$hudTelemetry$6":I
    if-eqz v4, :cond_f

    if-lez v5, :cond_f

    const/4 v13, 0x1

    goto :goto_a

    :cond_f
    const/4 v13, 0x0

    .end local v5    # "it":I
    .end local v7    # "$i$a$-takeIf-FireRedTrackingView$hudTelemetry$6":I
    :goto_a
    if-eqz v13, :cond_10

    goto :goto_b

    :cond_10
    const/4 v1, 0x0

    :goto_b
    if-eqz v1, :cond_11

    .line 1707
    nop

    .line 1708
    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 1849
    nop

    .local v1, "it":I
    const/4 v5, 0x0

    .line 1708
    .local v5, "$i$a$-let-FireRedTrackingView$hudTelemetry$7":I
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " Hidden"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .end local v1    # "it":I
    .end local v5    # "$i$a$-let-FireRedTrackingView$hudTelemetry$7":I
    goto :goto_c

    :cond_11
    const/4 v5, 0x0

    :goto_c
    const/4 v1, 0x1

    aput-object v5, v6, v1

    .line 1705
    nop

    .line 1704
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v18, v1

    check-cast v18, Ljava/lang/Iterable;

    .line 1709
    const-string v1, "  \u00b7  "

    move-object/from16 v19, v1

    check-cast v19, Ljava/lang/CharSequence;

    const/16 v25, 0x3e

    const/16 v26, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    invoke-static/range {v18 .. v26}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 1710
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->badges:[Z

    array-length v5, v1

    invoke-static {v1, v5}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object v12

    const-string v1, "copyOf(...)"

    invoke-static {v12, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1711
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->party:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    const/4 v5, 0x6

    invoke-static {v1, v5}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1930
    .local v5, "$i$f$map":I
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v1, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v1

    .local v7, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 1931
    .local v8, "$i$f$mapTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_d
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_14

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 1932
    .local v14, "item$iv$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    .local v15, "pokemon":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    const/16 v16, 0x0

    .line 1712
    .local v16, "$i$a$-map-FireRedTrackingView$hudTelemetry$8":I
    move-object/from16 v18, v1

    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .local v18, "$this$map$iv":Ljava/lang/Iterable;
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->getSpeciesId()I

    move-result v1

    .line 1713
    .local v1, "speciesId":I
    move-object/from16 v19, v2

    .end local v2    # "visibleItems":Ljava/util/List;
    .local v19, "visibleItems":Ljava/util/List;
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;

    .line 1714
    nop

    .line 1715
    move/from16 v20, v3

    .end local v3    # "showPickups":Z
    .local v20, "showPickups":Z
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleDexMetadata:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;

    if-eqz v3, :party_bar_asset_name

    invoke-virtual {v3, v1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;->entryForSpeciesId(I)Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;

    move-result-object v3

    if-eqz v3, :party_bar_asset_name

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;->getName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :party_bar_asset_name

    move/from16 v21, v4

    goto :goto_f

    :party_bar_asset_name
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;

    move-result-object v3

    if-eqz v3, :cond_13

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;->getName()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_12

    goto :goto_e

    :cond_12
    move/from16 v21, v4

    goto :goto_f

    :cond_13
    :goto_e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v21, v4

    .end local v4    # "showHidden":Z
    .local v21, "showHidden":Z
    const-string v4, "#"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1716
    :goto_f
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny()Z

    move-result v0

    invoke-virtual {v4, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->sprite(IZ)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object/from16 v4, p0
    invoke-static {v4, v15, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->party(Ljava/lang/Object;Ljava/lang/Object;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v0

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny()Z

    move-result v4

    .line 1713
    invoke-direct {v2, v1, v3, v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;-><init>(ILjava/lang/String;Landroid/graphics/Bitmap;Z)V

    iget-boolean v0, v15, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->egg:Z
    if-eqz v0, :party_member_ready
    move-object/from16 v0, p0
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    move-object/from16 v1, p0
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v1
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;->forEgg(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;
    move-result-object v2
    :party_member_ready

    .line 1717
    nop

    .line 1932
    .end local v1    # "speciesId":I
    .end local v15    # "pokemon":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    .end local v16    # "$i$a$-map-FireRedTrackingView$hudTelemetry$8":I
    invoke-interface {v6, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, v19

    move/from16 v3, v20

    move/from16 v4, v21

    goto :goto_d

    .line 1933
    .end local v14    # "item$iv$iv":Ljava/lang/Object;
    .end local v18    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v19    # "visibleItems":Ljava/util/List;
    .end local v20    # "showPickups":Z
    .end local v21    # "showHidden":Z
    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    .restart local v2    # "visibleItems":Ljava/util/List;
    .restart local v3    # "showPickups":Z
    .restart local v4    # "showHidden":Z
    :cond_14
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapTo":I
    move-object v13, v6

    check-cast v13, Ljava/util/List;

    .line 1930
    nop

    .line 1701
    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$map":I
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    move-object v8, v0

    invoke-direct/range {v8 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 1678
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->resetMapViewport()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 1797
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->locationWorker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 1798
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->treNativeMotion:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;
    if-eqz v0, :tre_native_detached
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->close()V
    :tre_native_detached

    .line 1799
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->locationClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V

    .line 1800
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V

    .line 1801
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->caughtReader:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->close()V

    .line 1802
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleDexMetadata:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;->close()V

    .line 1803
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetCatalog:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->close()V

    .line 1804
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 1805
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 32
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    const-string v0, "canvas"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1083
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythTrackerConfig;->drawWaiting(Ljava/lang/Object;Landroid/graphics/Canvas;)Z
    move-result v0
    if-eqz v0, :monomyth_waiting_finished
    return-void
    :monomyth_waiting_finished


    .line 1084
    iget-object v0, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1085
    iget-object v0, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 1086
    iget-object v0, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleEntries()Ljava/util/List;

    move-result-object v2

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->selectedOpponent:I

    invoke-virtual {v0, v12, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/util/List;I)V

    .line 1087
    return-void

    .line 1089
    :cond_0
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x0

    .line 1090
    .local v0, "$i$a$-synchronized-FireRedTrackingView$onDraw$render$1":I
    :try_start_0
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$RenderState;

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->objectLayerBitmap:Landroid/graphics/Bitmap;

    iget v6, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->objectLayerLeft:I

    iget v7, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->objectLayerTop:I

    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapSprites:Ljava/util/List;

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$RenderState;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IILjava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1089
    .end local v0    # "$i$a$-synchronized-FireRedTrackingView$onDraw$render$1":I
    monitor-exit v1

    move-object v0, v9

    .line 1092
    .local v0, "render":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$RenderState;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$RenderState;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    move-result-object v13

    .line 1093
    .local v13, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    iget-boolean v1, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->embeddedHud:Z

    if-nez v1, :cond_1

    invoke-direct {v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawHeader(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V

    .line 1094
    :cond_1
    if-nez v13, :cond_2

    .line 1095
    const-string v1, "Waiting for game"

    invoke-direct {v11, v12, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawCentered(Landroid/graphics/Canvas;Ljava/lang/String;)V

    .line 1096
    return-void

    .line 1098
    :cond_2
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$RenderState;->getMap()Landroid/graphics/Bitmap;

    move-result-object v14

    .line 1099
    .local v14, "map":Landroid/graphics/Bitmap;
    if-nez v14, :cond_3

    .line 1100
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v1

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No map asset for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v11, v12, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawCentered(Landroid/graphics/Canvas;Ljava/lang/String;)V

    .line 1101
    return-void

    .line 1104
    :cond_3
    const/16 v31, 0x0
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->config:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getGameId()Ljava/lang/String;
    move-result-object v3
    const-string v1, "pokemon_team_rocket_edition_dragonsden"
    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :tre_atlas_ready
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v4
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v5
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I
    move-result v6
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I
    move-result v7
    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->frame(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;IIII)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;
    move-result-object v31
    if-eqz v31, :tre_atlas_ready
    move-object/from16 v1, v31
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object v14
    :tre_atlas_ready
    invoke-direct {v11, v13}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->updateEclatMotion(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Z
    move-result v1
    if-eqz v1, :eclat_motion_frame_ready
    const-wide/16 v1, 0x10
    invoke-virtual {v11, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->postInvalidateDelayed(J)V
    :eclat_motion_frame_ready
    iget-boolean v1, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->embeddedHud:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    move v1, v2

    goto :goto_0

    :cond_4
    const/high16 v1, 0x42900000    # 72.0f

    invoke-direct {v11, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->dp(F)F

    move-result v1

    :goto_0
    move v15, v1

    .line 1105
    .local v15, "contentTop":F
    iget-boolean v1, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->embeddedHud:Z

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v1, :cond_5

    move v1, v3

    goto :goto_1

    :cond_5
    const/high16 v1, 0x41400000    # 12.0f

    :goto_1
    invoke-direct {v11, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->dp(F)F

    move-result v10

    .line 1106
    .local v10, "margin":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v4, v10, v3

    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v4, v5

    cmpg-float v1, v1, v4

    if-lez v1, :cond_f

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float v4, v15, v10

    add-float/2addr v4, v5

    cmpg-float v1, v1, v4

    if-lez v1, :cond_f

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-lez v1, :cond_f

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-gtz v1, :cond_6

    move/from16 v30, v10

    goto/16 :goto_8

    .line 1107
    :cond_6
    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Integer;

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v1, v5

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x1

    aput-object v4, v1, v6

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v7, 0x2

    aput-object v4, v1, v7

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v7, 0x3

    aput-object v4, v1, v7

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    .line 1108
    .local v9, "playerKey":Ljava/util/List;
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastCenteredPlayer:Ljava/util/List;

    invoke-static {v9, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 1109
    iput v2, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPanX:F

    .line 1110
    iput v2, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPanY:F

    .line 1111
    iput-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 1115
    :cond_7
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v4, v10, v3

    sub-float/2addr v1, v4

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float v8, v1, v4

    .line 1116
    .local v8, "horizontalScale":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v15

    sub-float/2addr v1, v10

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v7, v1, v4

    .line 1117
    .local v7, "verticalScale":F
    iget-boolean v1, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->embeddedHud:Z

    if-eqz v1, :cond_8

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapViewMode()Ljava/lang/String;

    move-result-object v1

    const-string v4, "fit"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 1118
    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_2

    .line 1120
    :cond_8
    invoke-static {v8, v7}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 1117
    :goto_2
    if-eqz v31, :tre_scale_ready
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getHeight()I
    move-result v4
    int-to-float v1, v4
    sub-float/2addr v1, v15
    const/high16 v4, 0x44000000    # 512.0f, 32 native tiles in the viewport
    div-float/2addr v1, v4
    :tre_scale_ready
    move/from16 v16, v1

    .line 1122
    .local v16, "baseScale":F
    iget v1, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapZoom:F

    mul-float v1, v1, v16

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    .line 1849
    .local v4, "it":F
    const/16 v17, 0x0

    .line 1122
    .local v17, "$i$a$-takeIf-FireRedTrackingView$onDraw$scale$1":I
    invoke-static {v4}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v18

    if-nez v18, :cond_9

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v18

    if-nez v18, :cond_9

    move/from16 v18, v6

    goto :goto_3

    :cond_9
    move/from16 v18, v5

    :goto_3
    if-eqz v18, :cond_a

    cmpl-float v2, v4, v2

    if-lez v2, :cond_a

    goto :goto_4

    :cond_a
    move v6, v5

    .end local v4    # "it":F
    .end local v17    # "$i$a$-takeIf-FireRedTrackingView$onDraw$scale$1":I
    :goto_4
    if-eqz v6, :cond_b

    goto :goto_5

    :cond_b
    const/4 v1, 0x0

    :goto_5
    if-eqz v1, :cond_e

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move v6, v1

    .line 1123
    .local v6, "scale":F
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v17, v1, v6

    .line 1124
    .local v17, "mapWidth":F
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v18, v1, v6

    .line 1125
    .local v18, "mapHeight":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v4, v10, v3

    sub-float v19, v1, v4

    .line 1126
    .local v19, "viewportWidth":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v15

    sub-float v20, v1, v10

    .line 1127
    .local v20, "viewportHeight":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v3

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v4

    invoke-direct {v11, v4, v13}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatDisplayX(ILcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)F
    move-result v4

    if-eqz v31, :tre_player_x_ready
    move-object/from16 v22, v31
    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->getOriginX()I
    move-result v22
    move/from16 v2, v22
    int-to-float v2, v2
    add-float/2addr v4, v2
    :tre_player_x_ready

    const/high16 v21, 0x3f000000    # 0.5f

    add-float v4, v4, v21

    const/high16 v22, 0x41800000    # 16.0f

    mul-float v4, v4, v22

    mul-float/2addr v4, v6

    sub-float/2addr v1, v4

    iget v4, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPanX:F

    add-float/2addr v4, v1

    .line 1128
    .local v4, "desiredLeft":F
    div-float v1, v20, v3

    add-float/2addr v1, v15

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v2

    invoke-direct {v11, v2, v13}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->eclatDisplayY(ILcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)F
    move-result v2

    if-eqz v31, :tre_player_y_ready
    move-object/from16 v24, v31
    invoke-virtual/range {v24 .. v24}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->getOriginY()I
    move-result v24
    move/from16 v5, v24
    int-to-float v5, v5
    add-float/2addr v2, v5
    :tre_player_y_ready

    add-float v2, v2, v21

    mul-float v2, v2, v22

    mul-float/2addr v2, v6

    sub-float/2addr v1, v2

    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPanY:F

    add-float/2addr v2, v1

    .line 1129
    .local v2, "desiredTop":F
    cmpg-float v1, v17, v19

    if-gtz v1, :cond_c

    .line 1130
    sub-float v1, v19, v17

    div-float/2addr v1, v3

    add-float/2addr v1, v10

    goto :goto_6

    .line 1132
    :cond_c
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v10

    sub-float v1, v1, v17

    invoke-static {v4, v1, v10}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    .line 1129
    :goto_6
    nop

    .line 1134
    .local v1, "left":F
    cmpg-float v21, v18, v20

    if-gtz v21, :cond_d

    .line 1135
    sub-float v21, v20, v18

    div-float v21, v21, v3

    add-float v21, v15, v21

    goto :goto_7

    .line 1137
    :cond_d
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v10

    sub-float v3, v3, v18

    invoke-static {v2, v3, v15}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v21

    .line 1134
    :goto_7
    move/from16 v3, v21

    .line 1139
    .local v3, "top":F
    new-instance v5, Landroid/graphics/RectF;

    move/from16 v22, v2

    .end local v2    # "desiredTop":F
    .local v22, "desiredTop":F
    add-float v2, v1, v17

    move/from16 v24, v4

    .end local v4    # "desiredLeft":F
    .local v24, "desiredLeft":F
    add-float v4, v3, v18

    invoke-direct {v5, v1, v3, v2, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1141
    .local v5, "destination":Landroid/graphics/RectF;
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 1142
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v10

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v10

    invoke-virtual {v12, v10, v15, v2, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 1143
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xff

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1144
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1145
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1146
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1147
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v12, v14, v4, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1148
    invoke-virtual {v12, v5}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    if-eqz v31, :tre_neighbor_items_done
    move-object/from16 v22, v31
    move-object/from16 v23, v12
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->flags:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;
    move-object/from16 v24, v2
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v25
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v26
    move/from16 v27, v1
    move/from16 v28, v3
    move/from16 v29, v6
    invoke-static/range {v22 .. v29}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->drawNeighborItemBalls(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;IIFFF)V
    :tre_neighbor_items_done

    if-eqz v31, :tre_visited_actors_done
    move-object/from16 v22, v31
    move-object/from16 v23, v12
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->flags:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;
    move-object/from16 v24, v2
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$RenderState;->getSprites()Ljava/util/List;
    move-result-object v25
    move-object/from16 v26, v13
    move/from16 v27, v1
    move/from16 v28, v3
    move/from16 v29, v6
    invoke-static/range {v22 .. v29}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->rememberAndDrawVisitedActors(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;FFF)V
    :tre_visited_actors_done

    .line 1149
    nop

    .line 1150
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$RenderState;->getObjectLayer()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$RenderState;->getObjectLayerLeft()I

    move-result v21

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$RenderState;->getObjectLayerTop()I

    move-result v23

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$RenderState;->getSprites()Ljava/util/List;

    move-result-object v25

    .line 1151
    nop

    .line 1149
    move v2, v1

    .end local v1    # "left":F
    .local v2, "left":F
    move-object/from16 v1, p0

    move/from16 v26, v2

    .end local v2    # "left":F
    .local v26, "left":F
    move-object/from16 v2, p1

    move/from16 v27, v3

    .end local v3    # "top":F
    .local v27, "top":F
    move-object v3, v14

    move-object/from16 v28, v5

    .end local v5    # "destination":Landroid/graphics/RectF;
    .local v28, "destination":Landroid/graphics/RectF;
    move/from16 v5, v21

    move/from16 v21, v6

    .end local v6    # "scale":F
    .local v21, "scale":F
    move/from16 v6, v23

    move/from16 v23, v7

    .end local v7    # "verticalScale":F
    .local v23, "verticalScale":F
    move-object/from16 v7, v25

    move/from16 v25, v8

    .end local v8    # "horizontalScale":F
    .local v25, "horizontalScale":F
    move/from16 v8, v26

    move-object/from16 v29, v9

    .end local v9    # "playerKey":Ljava/util/List;
    .local v29, "playerKey":Ljava/util/List;
    move/from16 v9, v27

    move/from16 v30, v10

    .end local v10    # "margin":F
    .local v30, "margin":F
    move/from16 v10, v21

    if-eqz v31, :tre_overlay_origin_ready
    const/high16 v15, 0x41800000    # 16.0f
    move-object/from16 v3, v31
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->getOriginX()I
    move-result v3
    int-to-float v3, v3
    mul-float/2addr v3, v15
    mul-float/2addr v3, v10
    add-float/2addr v8, v3
    move-object/from16 v3, v31
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->getOriginY()I
    move-result v3
    int-to-float v3, v3
    mul-float/2addr v3, v15
    mul-float/2addr v3, v10
    add-float/2addr v9, v3
    move/from16 v26, v8
    move/from16 v27, v9
    move/from16 v8, v26
    move/from16 v9, v27
    :tre_overlay_origin_ready
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$RenderState;->getMap()Landroid/graphics/Bitmap;
    move-result-object v3
    move-object/from16 v11, v13
    invoke-direct/range {v1 .. v11}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawRomObjectLayer(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IILjava/util/List;FFFLcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V
    move-object/from16 v11, p0

    if-eqz v31, :tre_missing_active_actors_done
    move-object/from16 v22, v31
    move-object/from16 v23, v12
    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->flags:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;
    move-object/from16 v24, v3
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$RenderState;->getSprites()Ljava/util/List;
    move-result-object v3
    move-object/from16 v25, v3
    move-object/from16 v26, v13
    move/from16 v27, v8
    move/from16 v28, v9
    move/from16 v29, v21
    invoke-static/range {v22 .. v29}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->drawMissingActiveActors(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;FFF)V
    move/from16 v26, v8
    move/from16 v27, v9
    :tre_missing_active_actors_done

    .line 1153
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$RenderState;->getSprites()Ljava/util/List;

    move-result-object v4

    move-object v3, v13

    move/from16 v5, v26

    move/from16 v6, v27

    move/from16 v7, v21

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawSprites(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/util/List;FFF)V

    .line 1156
    nop

    .end local v21    # "scale":F
    .end local v26    # "left":F
    .end local v27    # "top":F
    .local v7, "scale":F
    .local v8, "left":F
    .local v9, "top":F
    invoke-direct {v11, v12, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawHiddenItems(Landroid/graphics/Canvas;FFF)V

    .line 1157
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$RenderState;->getSprites()Ljava/util/List;

    move-result-object v3

    move v4, v8

    move v5, v9

    move v6, v7

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawItemPulses(Landroid/graphics/Canvas;Ljava/util/List;FFF)V

    invoke-direct {v11}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->currentUnclaimedMapItems()Ljava/util/List;

    move-result-object v2

    if-eqz v31, :tre_neighbor_item_targets_done
    move-object/from16 v22, v31
    move-object/from16 v23, v2
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->flags:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;
    move-object/from16 v24, v2
    move-object/from16 v2, v23
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v25
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v26
    invoke-static/range {v22 .. v26}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->appendNeighborItemTargets(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;II)Ljava/util/List;
    move-result-object v2
    :tre_neighbor_item_targets_done

    move-object v0, v11

    move-object v1, v12

    move v3, v8

    move v4, v9

    move v5, v7

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->update(Landroid/view/View;Landroid/graphics/Canvas;Ljava/util/List;FFF)V

    .line 1158
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 1159
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->drawEncounterPanel(Landroid/graphics/Canvas;)V

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->draw(Landroid/view/View;Landroid/graphics/Canvas;)V

    .line 1160
    return-void

    .line 1122
    .end local v17    # "mapWidth":F
    .end local v18    # "mapHeight":F
    .end local v19    # "viewportWidth":F
    .end local v20    # "viewportHeight":F
    .end local v22    # "desiredTop":F
    .end local v23    # "verticalScale":F
    .end local v24    # "desiredLeft":F
    .end local v25    # "horizontalScale":F
    .end local v28    # "destination":Landroid/graphics/RectF;
    .end local v29    # "playerKey":Ljava/util/List;
    .end local v30    # "margin":F
    .local v7, "verticalScale":F
    .local v8, "horizontalScale":F
    .local v9, "playerKey":Ljava/util/List;
    .restart local v10    # "margin":F
    :cond_e
    return-void

    .line 1106
    .end local v7    # "verticalScale":F
    .end local v8    # "horizontalScale":F
    .end local v9    # "playerKey":Ljava/util/List;
    .end local v16    # "baseScale":F
    :cond_f
    move/from16 v30, v10

    .end local v10    # "margin":F
    .restart local v30    # "margin":F
    :goto_8
    return-void

    .line 1089
    .end local v0    # "render":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$RenderState;
    .end local v13    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .end local v14    # "map":Landroid/graphics/Bitmap;
    .end local v15    # "contentTop":F
    .end local v30    # "margin":F
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6
    .param p1, "event"    # Landroid/view/MotionEvent;

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1624
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->handlesSpecies(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1625
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->selectedOpponent:I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v4

    invoke-static {v3, v1, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;

    .line 1626
    .local v0, "opponent":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->onBattleDexSpeciesSelected:Lkotlin/jvm/functions/Function1;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getSpecies()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1627
    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->performClick()Z

    .line 1628
    return v2

    .line 1630
    .end local v0    # "opponent":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v0, p1, v3}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->handles(Landroid/view/MotionEvent;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1631
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->selectedOpponent:I

    add-int/2addr v0, v2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->selectedOpponent:I

    .line 1632
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->invalidate()V

    .line 1633
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->performClick()Z

    .line 1634
    return v2

    .line 1636
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1637
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->invalidate()V

    .line 1638
    return v2

    .line 1640
    :cond_3
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_item_preview_not_handled

    return v2

    :cond_item_preview_not_handled
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 1641
    .local v0, "gestured":Z
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v3, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 1642
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    packed-switch v3, :pswitch_data_0

    :pswitch_0
    goto :goto_1

    .line 1648
    :pswitch_1
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->panning:Z

    goto :goto_1

    .line 1649
    :pswitch_2
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->panning:Z

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v3}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result v3

    if-nez v3, :cond_5

    .line 1650
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPanX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastTouchX:F

    sub-float/2addr v4, v5

    add-float/2addr v3, v4

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPanX:F

    .line 1651
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPanY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastTouchY:F

    sub-float/2addr v4, v5

    add-float/2addr v3, v4

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapPanY:F

    .line 1652
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastTouchX:F

    .line 1653
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastTouchY:F

    .line 1654
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->invalidate()V

    goto :goto_1

    .line 1656
    :pswitch_3
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->panning:Z

    goto :goto_1

    .line 1644
    :pswitch_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastTouchX:F

    .line 1645
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->lastTouchY:F

    .line 1646
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->mapZoom:F

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->minimumMapZoom()F

    move-result v4

    const v5, 0x3c23d70a    # 0.01f

    add-float/2addr v4, v5

    cmpl-float v3, v3, v4

    if-lez v3, :cond_4

    move v3, v2

    goto :goto_0

    :cond_4
    move v3, v1

    :goto_0
    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->panning:Z

    .line 1658
    :cond_5
    :goto_1
    if-nez v0, :cond_6

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    if-nez v3, :cond_6

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    if-eqz v3, :cond_7

    :cond_6
    move v1, v2

    :cond_7
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public setHudEmbedded(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 1662
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->embeddedHud:Z

    .line 1663
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->resetMapViewport()V

    .line 1664
    return-void
.end method

.method public setOnBattleDexSpeciesSelected(Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .param p1, "listener"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 1767
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->onBattleDexSpeciesSelected:Lkotlin/jvm/functions/Function1;

    .line 1768
    return-void
.end method
