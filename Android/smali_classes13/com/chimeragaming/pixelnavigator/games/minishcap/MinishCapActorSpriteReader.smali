.class public final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;
.super Ljava/lang/Object;
.source "MinishCapActorSpriteReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ActorVisualKey;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$PieceBitmapKey;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$PlacementKey;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcRenderKey;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMinishCapActorSpriteReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MinishCapActorSpriteReader.kt\ncom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 5 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 6 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,1669:1\n827#2:1670\n855#2,2:1671\n774#2:1673\n865#2,2:1674\n1557#2:1676\n1628#2,3:1677\n1557#2:1680\n1628#2,3:1681\n1611#2,9:1684\n1863#2:1693\n1864#2:1696\n1620#2:1697\n1279#2,2:1698\n1293#2,4:1700\n1279#2,2:1704\n1293#2,4:1706\n1279#2,2:1717\n1293#2,2:1719\n1296#2:1735\n774#2:1736\n865#2,2:1737\n1863#2:1739\n774#2:1740\n865#2,2:1741\n1864#2:1743\n1611#2,9:1744\n1863#2:1753\n1864#2:1755\n1620#2:1756\n774#2:1757\n865#2,2:1758\n1557#2:1760\n1628#2,3:1761\n1611#2,9:1764\n1863#2:1773\n1864#2:1775\n1620#2:1776\n774#2:1777\n865#2,2:1778\n1368#2:1780\n1454#2,5:1781\n1663#2,8:1786\n1863#2,2:1794\n1863#2,2:1796\n774#2:1798\n865#2,2:1799\n1557#2:1801\n1628#2,3:1802\n1368#2:1805\n1454#2,2:1806\n1557#2:1808\n1628#2,3:1809\n1456#2,3:1812\n1611#2,9:1815\n1863#2:1824\n1611#2,9:1825\n1863#2:1834\n1864#2:1836\n1620#2:1837\n1863#2,2:1838\n1864#2:1841\n1620#2:1842\n1368#2:1850\n1454#2,2:1851\n1863#2,2:1853\n1611#2,9:1855\n1863#2:1864\n1864#2:1866\n1620#2:1867\n1863#2,2:1868\n1456#2,3:1870\n1663#2,8:1873\n1611#2,9:1882\n1863#2:1891\n1864#2:1893\n1620#2:1894\n1863#2,2:1896\n774#2:1898\n865#2,2:1899\n1611#2,9:1901\n1863#2:1910\n1864#2:1912\n1620#2:1913\n1246#2,4:1916\n1368#2:1920\n1454#2,5:1921\n1279#2,2:1926\n1293#2,4:1928\n1863#2,2:1932\n1663#2,8:1934\n1863#2,2:1942\n1863#2,2:1944\n1734#2,3:1949\n1755#2,3:1952\n1734#2,3:1955\n1246#2,4:1961\n1557#2:1965\n1628#2,3:1966\n1557#2:1971\n1628#2,3:1972\n1734#2,3:1976\n1567#2:1983\n1598#2,4:1984\n1368#2:1991\n1454#2,2:1992\n785#2:1994\n796#2:1995\n1872#2,2:1996\n797#2,2:1998\n1874#2:2000\n799#2:2001\n1456#2,3:2002\n1279#2,2:2005\n1293#2,4:2007\n1557#2:2011\n1628#2,3:2012\n1863#2,2:2015\n1863#2,2:2017\n1863#2,2:2019\n1611#2,9:2021\n1863#2:2030\n1864#2:2032\n1620#2:2033\n1557#2:2047\n1628#2,3:2048\n1557#2:2064\n1628#2,3:2065\n1872#2,3:2069\n774#2:2073\n865#2,2:2074\n1279#2,2:2076\n1293#2,4:2078\n1557#2:2082\n1628#2,3:2083\n1863#2,2:2086\n774#2:2088\n865#2,2:2089\n1557#2:2091\n1628#2,3:2092\n1187#2,2:2097\n1261#2,4:2099\n1557#2:2103\n1628#2,3:2104\n1557#2:2111\n1628#2,3:2112\n1557#2:2117\n1628#2,3:2118\n1557#2:2123\n1628#2,3:2124\n1246#2,4:2129\n1557#2:2133\n1628#2,3:2134\n1611#2,9:2139\n1863#2:2148\n1864#2:2150\n1620#2:2151\n1863#2:2152\n1863#2,2:2153\n1864#2:2155\n1557#2:2156\n1628#2,3:2157\n1863#2,2:2160\n774#2:2162\n865#2,2:2163\n1611#2,9:2165\n1863#2:2174\n1864#2:2176\n1620#2:2177\n1863#2,2:2178\n774#2:2180\n865#2,2:2181\n1611#2,9:2183\n1863#2:2192\n1864#2:2194\n1620#2:2195\n1557#2:2196\n1628#2,3:2197\n1663#2,8:2200\n1863#2,2:2208\n1863#2,2:2210\n1611#2,9:2212\n1863#2:2221\n1864#2:2223\n1620#2:2224\n1368#2:2225\n1454#2,2:2226\n1611#2,9:2228\n1863#2:2237\n1864#2:2239\n1620#2:2240\n1456#2,3:2241\n1611#2,9:2244\n1863#2:2253\n1864#2:2255\n1620#2:2256\n1557#2:2257\n1628#2,3:2258\n1863#2,2:2264\n1#3:1694\n1#3:1695\n1#3:1754\n1#3:1774\n1#3:1835\n1#3:1840\n1#3:1865\n1#3:1892\n1#3:1911\n1#3:2031\n1#3:2044\n1#3:2061\n1#3:2149\n1#3:2175\n1#3:2193\n1#3:2222\n1#3:2238\n1#3:2254\n487#4,7:1710\n503#4,7:1843\n462#4:1914\n412#4:1915\n462#4:1959\n412#4:1960\n462#4:2127\n412#4:2128\n381#4,3:2261\n384#4,4:2266\n381#4,7:2270\n1843#5,14:1721\n216#6:1881\n217#6:1895\n216#6,2:1946\n216#6:1948\n217#6:1958\n216#6,2:1969\n216#6:1975\n217#6:1979\n77#6:1980\n97#6,2:1981\n99#6,3:1988\n136#6,9:2034\n216#6:2043\n217#6:2045\n145#6:2046\n136#6,9:2051\n216#6:2060\n217#6:2062\n145#6:2063\n216#6:2068\n217#6:2072\n216#6,2:2095\n216#6,2:2107\n216#6,2:2109\n216#6,2:2115\n216#6,2:2121\n216#6,2:2137\n*S KotlinDebug\n*F\n+ 1 MinishCapActorSpriteReader.kt\ncom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader\n*L\n228#1:1670\n228#1:1671,2\n236#1:1673\n236#1:1674,2\n239#1:1676\n239#1:1677,3\n243#1:1680\n243#1:1681,3\n253#1:1684,9\n253#1:1693\n253#1:1696\n253#1:1697\n261#1:1698,2\n261#1:1700,4\n275#1:1704,2\n275#1:1706,4\n286#1:1717,2\n286#1:1719,2\n286#1:1735\n303#1:1736\n303#1:1737,2\n314#1:1739\n320#1:1740\n320#1:1741,2\n314#1:1743\n331#1:1744,9\n331#1:1753\n331#1:1755\n331#1:1756\n362#1:1757\n362#1:1758,2\n366#1:1760\n366#1:1761,3\n368#1:1764,9\n368#1:1773\n368#1:1775\n368#1:1776\n370#1:1777\n370#1:1778,2\n374#1:1780\n374#1:1781,5\n377#1:1786,8\n379#1:1794,2\n397#1:1796,2\n413#1:1798\n413#1:1799,2\n419#1:1801\n419#1:1802,3\n422#1:1805\n422#1:1806,2\n423#1:1808\n423#1:1809,3\n422#1:1812,3\n427#1:1815,9\n427#1:1824\n430#1:1825,9\n430#1:1834\n430#1:1836\n430#1:1837\n430#1:1838,2\n427#1:1841\n427#1:1842\n440#1:1850\n440#1:1851,2\n443#1:1853,2\n444#1:1855,9\n444#1:1864\n444#1:1866\n444#1:1867\n444#1:1868,2\n440#1:1870,3\n446#1:1873,8\n450#1:1882,9\n450#1:1891\n450#1:1893\n450#1:1894\n491#1:1896,2\n505#1:1898\n505#1:1899,2\n510#1:1901,9\n510#1:1910\n510#1:1912\n510#1:1913\n518#1:1916,4\n522#1:1920\n522#1:1921,5\n524#1:1926,2\n524#1:1928,4\n528#1:1932,2\n529#1:1934,8\n529#1:1942,2\n532#1:1944,2\n556#1:1949,3\n562#1:1952,3\n571#1:1955,3\n590#1:1961,4\n594#1:1965\n594#1:1966,3\n605#1:1971\n605#1:1972,3\n613#1:1976,3\n623#1:1983\n623#1:1984,4\n629#1:1991\n629#1:1992,2\n631#1:1994\n631#1:1995\n631#1:1996,2\n631#1:1998,2\n631#1:2000\n631#1:2001\n629#1:2002,3\n633#1:2005,2\n633#1:2007,4\n636#1:2011\n636#1:2012,3\n638#1:2015,2\n639#1:2017,2\n641#1:2019,2\n653#1:2021,9\n653#1:2030\n653#1:2032\n653#1:2033\n663#1:2047\n663#1:2048,3\n669#1:2064\n669#1:2065,3\n685#1:2069,3\n845#1:2073\n845#1:2074,2\n848#1:2076,2\n848#1:2078,4\n849#1:2082\n849#1:2083,3\n851#1:2086,2\n874#1:2088\n874#1:2089,2\n876#1:2091\n876#1:2092,3\n896#1:2097,2\n896#1:2099,4\n900#1:2103\n900#1:2104,3\n921#1:2111\n921#1:2112,3\n930#1:2117\n930#1:2118,3\n944#1:2123\n944#1:2124,3\n946#1:2129,4\n950#1:2133\n950#1:2134,3\n1006#1:2139,9\n1006#1:2148\n1006#1:2150\n1006#1:2151\n1029#1:2152\n1035#1:2153,2\n1029#1:2155\n1059#1:2156\n1059#1:2157,3\n1063#1:2160,2\n1071#1:2162\n1071#1:2163,2\n1073#1:2165,9\n1073#1:2174\n1073#1:2176\n1073#1:2177\n1078#1:2178,2\n1087#1:2180\n1087#1:2181,2\n1087#1:2183,9\n1087#1:2192\n1087#1:2194\n1087#1:2195\n1091#1:2196\n1091#1:2197,3\n1091#1:2200,8\n1093#1:2208,2\n1107#1:2210,2\n1147#1:2212,9\n1147#1:2221\n1147#1:2223\n1147#1:2224\n1180#1:2225\n1180#1:2226,2\n1181#1:2228,9\n1181#1:2237\n1181#1:2239\n1181#1:2240\n1180#1:2241,3\n1204#1:2244,9\n1204#1:2253\n1204#1:2255\n1204#1:2256\n1230#1:2257\n1230#1:2258,3\n1236#1:2264,2\n253#1:1695\n331#1:1754\n368#1:1774\n430#1:1835\n427#1:1840\n444#1:1865\n450#1:1892\n510#1:1911\n653#1:2031\n657#1:2044\n664#1:2061\n1006#1:2149\n1073#1:2175\n1087#1:2193\n1147#1:2222\n1181#1:2238\n1204#1:2254\n283#1:1710,7\n438#1:1843,7\n518#1:1914\n518#1:1915\n590#1:1959\n590#1:1960\n946#1:2127\n946#1:2128\n1232#1:2261,3\n1232#1:2266,4\n1361#1:2270,7\n299#1:1721,14\n448#1:1881\n448#1:1895\n536#1:1946,2\n549#1:1948\n549#1:1958\n597#1:1969,2\n608#1:1975\n608#1:1979\n621#1:1980\n621#1:1981,2\n621#1:1988,3\n657#1:2034,9\n657#1:2043\n657#1:2045\n657#1:2046\n664#1:2051,9\n664#1:2060\n664#1:2062\n664#1:2063\n671#1:2068\n671#1:2072\n880#1:2095,2\n903#1:2107,2\n912#1:2109,2\n924#1:2115,2\n934#1:2121,2\n952#1:2137,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00ea\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010%\n\u0002\u0010\u0008\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010#\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010$\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0010\"\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0012\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0005\n\u0002\u0008\u001c*\u0004\u000f\u0012\u0015#\u0018\u0000 \u00a1\u00012\u00020\u0001:2\u0089\u0001\u008a\u0001\u008b\u0001\u008c\u0001\u008d\u0001\u008e\u0001\u008f\u0001\u0090\u0001\u0091\u0001\u0092\u0001\u0093\u0001\u0094\u0001\u0095\u0001\u0096\u0001\u0097\u0001\u0098\u0001\u0099\u0001\u009a\u0001\u009b\u0001\u009c\u0001\u009d\u0001\u009e\u0001\u009f\u0001\u00a0\u0001\u00a1\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0018\u0010%\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00080\'0&JL\u0010(\u001a\u00020)2\u000c\u0010*\u001a\u0008\u0012\u0004\u0012\u00020+0&2\u0006\u0010,\u001a\u00020\u00082\u0006\u0010-\u001a\u00020\u00082\u0006\u0010.\u001a\u00020\u00082\u0006\u0010/\u001a\u00020\u00082\u0016\u0008\u0002\u00100\u001a\u0010\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u000202\u0018\u000101J:\u00103\u001a\u0008\u0012\u0004\u0012\u0002040&2\u000c\u0010*\u001a\u0008\u0012\u0004\u0012\u00020+0&2\u0006\u0010,\u001a\u00020\u00082\u0006\u0010-\u001a\u00020\u00082\u0006\u0010.\u001a\u00020\u00082\u0006\u0010/\u001a\u00020\u0008J2\u00105\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u001e012\u000c\u0010*\u001a\u0008\u0012\u0004\u0012\u00020+0&2\u0006\u00106\u001a\u0002022\u0006\u00107\u001a\u000208H\u0002J2\u00109\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u001e012\u000c\u0010*\u001a\u0008\u0012\u0004\u0012\u00020+0&2\u0006\u00106\u001a\u0002022\u0006\u00107\u001a\u000208H\u0002J\u0016\u0010:\u001a\u00020;2\u000c\u0010<\u001a\u0008\u0012\u0004\u0012\u00020\u00180&H\u0002J\u0012\u0010=\u001a\u0004\u0018\u00010>2\u0006\u0010?\u001a\u00020\u0018H\u0002J \u0010@\u001a\n\u0012\u0004\u0012\u00020\u0008\u0018\u00010&2\u0006\u0010?\u001a\u00020\u00182\u0006\u0010A\u001a\u000202H\u0002J4\u0010B\u001a\u0016\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00080\'\u0018\u00010&2\u0006\u0010?\u001a\u00020\u00182\u0006\u0010C\u001a\u00020\u00082\u0006\u0010D\u001a\u000202H\u0002J\u0016\u0010E\u001a\u00020;2\u000c\u0010<\u001a\u0008\u0012\u0004\u0012\u00020\u00180&H\u0002J>\u0010F\u001a\u0004\u0018\u00010\u001e2\u0006\u0010G\u001a\u00020\r2\u0006\u0010H\u001a\u0002022\u0006\u0010I\u001a\u0002022\u0006\u00107\u001a\u0002082\u0008\u0008\u0002\u0010J\u001a\u0002082\u0008\u0008\u0002\u0010K\u001a\u000208H\u0002J\u0010\u0010L\u001a\u00020\u00082\u0006\u0010?\u001a\u00020\u0018H\u0002J\u000c\u0010M\u001a\u00020\u0018*\u00020+H\u0002J8\u0010N\u001a\u0008\u0012\u0004\u0012\u00020\u000b0O2\u000c\u0010*\u001a\u0008\u0012\u0004\u0012\u00020+0&2\u001a\u0010P\u001a\u0016\u0012\u0004\u0012\u00020+\u0012\u000c\u0012\n\u0012\u0004\u0012\u00020Q\u0018\u00010&01H\u0002J\u0016\u0010R\u001a\u00020;2\u000c\u0010<\u001a\u0008\u0012\u0004\u0012\u00020\u000b0OH\u0002Jr\u0010S\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u001e012\u000c\u0010*\u001a\u0008\u0012\u0004\u0012\u00020+0&2\u001a\u0010P\u001a\u0016\u0012\u0004\u0012\u00020+\u0012\u000c\u0012\n\u0012\u0004\u0012\u00020Q\u0018\u00010&012\u0012\u0010T\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\r012\u0006\u00106\u001a\u0002022\u0006\u00107\u001a\u0002082\u0006\u0010U\u001a\u0002022\u0006\u0010V\u001a\u00020\u0008H\u0002JL\u0010W\u001a\u0004\u0018\u00010\u001e2\u0006\u0010X\u001a\u00020+2\u000e\u0010Y\u001a\n\u0012\u0004\u0012\u00020Q\u0018\u00010&2\u0008\u0010Z\u001a\u0004\u0018\u00010\r2\u0006\u00106\u001a\u0002022\u0006\u00107\u001a\u0002082\u0006\u0010U\u001a\u0002022\u0006\u0010V\u001a\u00020\u0008H\u0002JX\u0010[\u001a\u0004\u0018\u00010\u001e2\u0006\u0010X\u001a\u00020+2\u000c\u0010\\\u001a\u0008\u0012\u0004\u0012\u00020]0&2\u0006\u0010,\u001a\u00020\u00082\u0006\u0010-\u001a\u00020\u00082\u0006\u0010.\u001a\u00020\u00082\u0006\u0010/\u001a\u00020\u00082\u0006\u00106\u001a\u0002022\u0006\u00107\u001a\u0002082\u0006\u0010U\u001a\u000202H\u0002J\u0018\u0010^\u001a\u0004\u0018\u00010\u001e2\u000c\u0010_\u001a\u0008\u0012\u0004\u0012\u00020`0&H\u0002J\u0014\u0010a\u001a\u00020b*\u00020+2\u0006\u0010G\u001a\u00020\rH\u0002J2\u0010c\u001a\u0004\u0018\u00010`2\u0006\u0010d\u001a\u00020b2\u0006\u0010e\u001a\u00020f2\u0006\u00106\u001a\u0002022\u0006\u00107\u001a\u0002082\u0006\u0010U\u001a\u000202H\u0002J\"\u0010g\u001a\n\u0012\u0004\u0012\u00020Q\u0018\u00010&2\u0006\u0010X\u001a\u00020+2\u0008\u0010D\u001a\u0004\u0018\u000102H\u0002J\u0014\u0010h\u001a\u0004\u0018\u00010\r2\u0008\u0010D\u001a\u0004\u0018\u000102H\u0002J*\u0010i\u001a\u0004\u0018\u00010j2\u0006\u0010k\u001a\u00020]2\u0006\u00106\u001a\u0002022\u0006\u00107\u001a\u0002082\u0006\u0010U\u001a\u000202H\u0002J.\u0010l\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u00010\'2\u0006\u0010k\u001a\u00020]2\u0006\u00107\u001a\u0002082\u0006\u0010m\u001a\u00020\u0008H\u0002J \u0010n\u001a\u00020\u00082\u0006\u0010D\u001a\u0002022\u0006\u0010o\u001a\u00020\u00082\u0006\u0010p\u001a\u00020\u0008H\u0002J\u0010\u0010q\u001a\u0002082\u0006\u0010k\u001a\u00020]H\u0002J \u0010r\u001a\u00020\u00082\u0006\u0010k\u001a\u00020]2\u0006\u0010s\u001a\u00020\u00082\u0006\u0010t\u001a\u00020\u0008H\u0002J\u0014\u0010u\u001a\u000208*\u00020+2\u0006\u0010k\u001a\u00020]H\u0002J\u0016\u0010v\u001a\u0008\u0012\u0004\u0012\u00020]0&2\u0006\u0010w\u001a\u000202H\u0002J&\u0010x\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u00010\'2\u0006\u0010y\u001a\u00020\u00082\u0006\u0010z\u001a\u00020\u0008H\u0002J*\u0010{\u001a\u0004\u0018\u00010j2\u0006\u0010k\u001a\u00020]2\u0006\u00106\u001a\u0002022\u0006\u00107\u001a\u0002082\u0006\u0010U\u001a\u000202H\u0002J\u000c\u0010|\u001a\u00020}*\u00020+H\u0002J\u0019\u0010~\u001a\u0002082\u0006\u0010\u007f\u001a\u00020\u00082\u0007\u0010\u0080\u0001\u001a\u00020\u0008H\u0002J\u0012\u0010\u0081\u0001\u001a\u0002082\u0007\u0010\u0082\u0001\u001a\u00020\tH\u0002J\u0012\u0010\u0083\u0001\u001a\u00020\u00082\u0007\u0010\u0084\u0001\u001a\u00020\u0008H\u0002J\u000e\u0010\u0085\u0001\u001a\u00020\u0008*\u00030\u0086\u0001H\u0002J\u0015\u0010\u0087\u0001\u001a\u00020\u0008*\u0002022\u0006\u0010o\u001a\u00020\u0008H\u0002J\u0015\u0010\u0088\u0001\u001a\u00020\t*\u0002022\u0006\u0010o\u001a\u00020\u0008H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000c\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\r0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0010R\u0010\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0013R\u0010\u0010\u0014\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0016R\u001a\u0010\u0017\u001a\u000e\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020\u00190\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u001bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u001d\u0012\u0004\u0012\u00020\u001e0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u001f\u001a\u000e\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020 0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010!\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u001bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\"\u001a\u00020#X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010$\u00a8\u0006\u00a2\u0001"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "spriteTableOffsets",
        "",
        "",
        "",
        "frameListAddresses",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;",
        "frameLayouts",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;",
        "pieceCache",
        "com/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$pieceCache$1",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$pieceCache$1;",
        "compositeCache",
        "com/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$compositeCache$1",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$compositeCache$1;",
        "lastRendered",
        "com/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$lastRendered$1",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$lastRendered$1;",
        "staticNpcSources",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;",
        "unsupportedStaticNpcs",
        "",
        "staticNpcSprites",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcRenderKey;",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
        "staticCompositeNpcSources",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;",
        "unsupportedStaticCompositeNpcs",
        "staticCompositeNpcSprites",
        "com/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;",
        "snapshotRequests",
        "",
        "Lkotlin/Pair;",
        "readFrame",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;",
        "actors",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
        "scrollX",
        "scrollY",
        "originX",
        "originY",
        "snapshot",
        "",
        "",
        "readLivePieces",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;",
        "renderDormantNpcs",
        "palettes",
        "oneDimensional",
        "",
        "renderDormantCompositeNpcs",
        "resolveStaticCompositeNpcSources",
        "",
        "keys",
        "staticCompositeRecipe",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;",
        "key",
        "staticCompositeFrames",
        "frame",
        "staticCompositeOffsets",
        "partCount",
        "bytes",
        "resolveStaticNpcSources",
        "renderStaticNpc",
        "layout",
        "graphics",
        "palette",
        "flipX",
        "flipY",
        "staticAnimationIndex",
        "dormantNpcKey",
        "requiredFrames",
        "",
        "extrasByActor",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;",
        "preloadFrameLayouts",
        "buildActorBitmaps",
        "directLayouts",
        "vram",
        "globalSpriteY",
        "renderActor",
        "actor",
        "extraParts",
        "directLayout",
        "renderLiveActor",
        "entries",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;",
        "composite",
        "placements",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;",
        "baseInstance",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;",
        "createPlacement",
        "instance",
        "part",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;",
        "parseExtraParts",
        "parseFrameLayout",
        "decodeOamCached",
        "Landroid/graphics/Bitmap;",
        "entry",
        "graphicsRange",
        "vramSize",
        "rangeHash",
        "offset",
        "count",
        "isHudPiece",
        "distanceTo",
        "x",
        "y",
        "ownsTrackedAffineEntry",
        "parseOam",
        "oam",
        "oamDimensions",
        "shape",
        "size",
        "decodeOam",
        "visualKey",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ActorVisualKey;",
        "validFrame",
        "spriteIndex",
        "frameIndex",
        "isReadableAddress",
        "address",
        "gbaColor",
        "value",
        "u8",
        "",
        "u16",
        "u32",
        "LivePiece",
        "RenderedActor",
        "SceneFrame",
        "AffineMatrix",
        "OamEntry",
        "FrameKey",
        "FramePart",
        "FrameLayout",
        "ExtraPart",
        "FrameInstance",
        "PieceBitmapKey",
        "Placement",
        "PlacementKey",
        "CompositeKey",
        "ActorVisualKey",
        "DormantNpcKey",
        "NpcDefinition",
        "SpritePointers",
        "StaticNpcSource",
        "StaticNpcRenderKey",
        "StaticCompositePartSource",
        "StaticCompositeNpcSource",
        "StaticCompositeRenderKey",
        "StaticCompositeRecipe",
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
.field public static final ACTOR_MATCH_DISTANCE:I = 0x2a
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final AFFINE_DOUBLE:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final AFFINE_ERASE:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final AFFINE_NORMAL:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ANIMATION_KEYFRAME_SIZE:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CARPENTER_NPC:I = 0x2a
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CARPENTER_PALETTE:I = 0x51
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CARPENTER_SPRITE:I = 0x3f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CARPENTER_SPRITE_LOAD_DATA:J = 0x8110ca8L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CARPENTER_TOOL_PALETTE:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CARPENTER_TOOL_PALETTE_BANK:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final COW_NPC:I = 0x31
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Companion;

.field public static final DISPCNT:J = 0x4000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final EWRAM:Lkotlin/ranges/LongRange;

.field public static final EXTRA_FRAME_FIRST_LEVEL:J = 0x10L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EXTRA_FRAME_OFFSETS:J = 0x89fb770L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EXTRA_PART_COUNT:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EXTRA_PART_SIZE:I = 0x10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EXTRA_SPRITES:J = 0x20000c0L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EXTRA_SPRITE_BYTES:I = 0xc00
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EXTRA_SPRITE_COUNT:I = 0x30
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EXTRA_SPRITE_SIZE:I = 0x40
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FIRST_ROM_OBJ_PALETTE:I = 0x16
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FRAME_OBJ_LISTS:J = 0x82f3d74L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FRAME_PART_SIZE:I = 0x5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GLOBAL_GFX_AND_PALETTES:J = 0x85a2e80L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GLOBAL_SPRITE_Y:J = 0x3000012L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GORON_NPC:I = 0x32
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GUARD_LOAD_GROUP_STRIDE:J = 0x10L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GUARD_NPC:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GUARD_PALETTE:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GUARD_PALETTE_BANK:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GUARD_SPRITE:I = 0x2b
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GUARD_SPRITE_LOAD_DATA:J = 0x810f524L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final IWRAM:Lkotlin/ranges/LongRange;

.field public static final LILYPAD_LARGE_OBJECT:I = 0x14
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_COMPOSITE_SIZE:I = 0x100
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_EXTRA_FRAME_OFFSET:J = 0x10000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_FRAME_LIST_BYTES:I = 0x141
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_FRAME_PARTS:I = 0x40
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_SPRITES:I = 0x400
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_STATIC_NPC_TILES:I = 0x80
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_TRACKED_AFFINE_TILE_DELTA:I = 0x7f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MIN_LILYPAD_SOURCE_SIZE:I = 0x20
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MUTOH_NPC:I = 0x29
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MUTOH_SPRITE:I = 0x3e
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MUTOH_SPRITE_LOAD_DATA:J = 0x8110c00L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final NONVISUAL_CONTROLLER_NPC:I = 0x4e
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final NPC_DEFINITIONS:J = 0x8114ae4L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final NPC_DEFINITION_MULTI_FORM:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final NPC_DEFINITION_SIZE:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final NPC_KIND:I = 0x7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OAM_MEMORY:J = 0x7000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OAM_SIZE:I = 0x400
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJECT_KIND:I = 0x6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJ_PALETTE:J = 0x5000200L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJ_PALETTE_OFFSETS:J = 0x8133368L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJ_PALETTE_SIZE:I = 0x200
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJ_VRAM:J = 0x6010000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJ_VRAM_HALF:I = 0x4000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJ_VRAM_SIZE:I = 0x8000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJ_WINDOW:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final ROM:Lkotlin/ranges/LongRange;

.field private static final ROM_STATIC_COMPOSITE_NPCS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final ROM_STATIC_SINGLE_PART_NPCS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final SPRITE_FRAME_SIZE:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SPRITE_LOAD_DATA_SIZE:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SPRITE_PTRS:J = 0x80029b4L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SPRITE_PTR_SIZE:I = 0x10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final TOWNSPERSON_BODY_FRAMES:[I

.field public static final TOWNSPERSON_BODY_SPRITE:I = 0x39
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TOWNSPERSON_DEFINITIONS:J = 0x81146f4L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final TOWNSPERSON_DELAYED_TYPES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final TOWNSPERSON_DIRECTION_FRAME_OFFSETS:[I

.field private static final TOWNSPERSON_HEAD_FRAMES:[I

.field public static final TOWNSPERSON_HEAD_SPRITE:I = 0x3a
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TOWNSPERSON_NPC:I = 0x6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TOWNSPERSON_PALETTE:I = 0x3e
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TOWNSPERSON_SPRITE_LOAD_DATA:J = 0x810b6d4L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final compositeCache:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$compositeCache$1;

.field private final frameLayouts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;",
            ">;"
        }
    .end annotation
.end field

.field private final frameListAddresses:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final lastRendered:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$lastRendered$1;

.field private final pieceCache:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$pieceCache$1;

.field private final spriteTableOffsets:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final staticCompositeNpcSources:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;",
            ">;"
        }
    .end annotation
.end field

.field private final staticCompositeNpcSprites:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;

.field private final staticNpcSources:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;",
            ">;"
        }
    .end annotation
.end field

.field private final staticNpcSprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcRenderKey;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;"
        }
    .end annotation
.end field

.field private final unsupportedStaticCompositeNpcs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;",
            ">;"
        }
    .end annotation
.end field

.field private final unsupportedStaticNpcs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$CWNy9AnDcarxpZVfW41Oi-CAfAU(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;I)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->preloadFrameLayouts$lambda$137(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$D8iwU9HujpgTRJqfgoqf0RlclzY(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)J
    .locals 2

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->readFrame$lambda$2(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static synthetic $r8$lambda$Dv5gAmfBhDwe_l0D6iRwsJjE1So(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;Ljava/util/Map$Entry;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->readFrame$lambda$16$lambda$13(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;Ljava/util/Map$Entry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$NdRki68t9JuL2BIBuZ2FX0y8T-A(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->readFrame$lambda$1(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$YJj6dRx_dkawMZU1JRgvn-sXBYE(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;)I
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->preloadFrameLayouts$lambda$136(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Companion;

    .line 1585
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Integer;

    const/16 v2, 0x31

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/16 v2, 0x32

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    invoke-static {v1}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM_STATIC_SINGLE_PART_NPCS:Ljava/util/Set;

    .line 1587
    nop

    .line 1588
    const/4 v1, 0x4

    new-array v2, v1, [Ljava/lang/Integer;

    const/4 v5, 0x6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v2, v3

    .line 1589
    const/16 v7, 0x8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v2, v4

    .line 1588
    nop

    .line 1590
    const/16 v9, 0x29

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v2, v0

    .line 1588
    nop

    .line 1591
    const/16 v9, 0x2a

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x3

    aput-object v9, v2, v10

    .line 1588
    nop

    .line 1587
    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    sput-object v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM_STATIC_COMPOSITE_NPCS:Ljava/util/Set;

    .line 1615
    nop

    .line 1616
    const/16 v2, 0x11

    new-array v9, v2, [Ljava/lang/Integer;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v9, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v9, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v9, v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v9, v10

    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v9, v1

    aput-object v6, v9, v0

    const/4 v0, 0x7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v9, v5

    aput-object v8, v9, v0

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v9, v7

    const/16 v4, 0xb

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v7, 0x9

    aput-object v6, v9, v7

    const/16 v6, 0xd

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v9, v0

    const/16 v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v9, v4

    const/16 v4, 0x10

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v8, 0xc

    aput-object v7, v9, v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v9, v6

    const/16 v2, 0x12

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v9, v0

    const/16 v0, 0x13

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v2, 0xf

    aput-object v0, v9, v2

    const/16 v0, 0x14

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v9, v4

    .line 1615
    invoke-static {v9}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->TOWNSPERSON_DELAYED_TYPES:Ljava/util/Set;

    .line 1618
    nop

    .line 1619
    nop

    .line 1620
    nop

    .line 1619
    nop

    .line 1620
    nop

    .line 1619
    nop

    .line 1620
    nop

    .line 1619
    nop

    .line 1620
    nop

    .line 1619
    nop

    .line 1620
    nop

    .line 1619
    nop

    .line 1620
    nop

    .line 1619
    nop

    .line 1620
    nop

    .line 1619
    nop

    .line 1620
    nop

    .line 1619
    nop

    .line 1620
    nop

    .line 1619
    nop

    .line 1620
    const/16 v0, 0x15

    new-array v2, v0, [I

    fill-array-data v2, :array_0

    .line 1619
    nop

    .line 1618
    sput-object v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->TOWNSPERSON_HEAD_FRAMES:[I

    .line 1622
    nop

    .line 1623
    nop

    .line 1624
    nop

    .line 1623
    nop

    .line 1624
    nop

    .line 1623
    nop

    .line 1624
    nop

    .line 1623
    nop

    .line 1624
    nop

    .line 1623
    nop

    .line 1624
    nop

    .line 1623
    nop

    .line 1624
    nop

    .line 1623
    nop

    .line 1624
    nop

    .line 1623
    nop

    .line 1624
    nop

    .line 1623
    nop

    .line 1624
    nop

    .line 1623
    nop

    .line 1624
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    .line 1623
    nop

    .line 1622
    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->TOWNSPERSON_BODY_FRAMES:[I

    .line 1626
    filled-new-array {v3, v5, v1, v5}, [I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->TOWNSPERSON_DIRECTION_FRAME_OFFSETS:[I

    .line 1664
    new-instance v0, Lkotlin/ranges/LongRange;

    const-wide/32 v1, 0x2000000

    const-wide/32 v3, 0x203ffff

    invoke-direct {v0, v1, v2, v3, v4}, Lkotlin/ranges/LongRange;-><init>(JJ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->EWRAM:Lkotlin/ranges/LongRange;

    .line 1665
    new-instance v0, Lkotlin/ranges/LongRange;

    const-wide/32 v1, 0x3000000

    const-wide/32 v3, 0x3007fff

    invoke-direct {v0, v1, v2, v3, v4}, Lkotlin/ranges/LongRange;-><init>(JJ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->IWRAM:Lkotlin/ranges/LongRange;

    .line 1666
    new-instance v0, Lkotlin/ranges/LongRange;

    const-wide/32 v1, 0x8000000

    const-wide/32 v3, 0x9ffffff

    invoke-direct {v0, v1, v2, v3, v4}, Lkotlin/ranges/LongRange;-><init>(JJ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x8
        0x80
        0x88
        0x18
        0x20
        0x90
        0x98
        0x40
        0x48
        0x68
        0x70
        0xa0
        0x50
        0x78
        0x10
        0x28
        0x30
        0x38
        0x58
        0x60
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x36
        0x36
        0x9
        0x9
        0x3f
        0x3f
        0x24
        0x24
        0x2d
        0x2d
        0x3f
        0x24
        0x2d
        0x0
        0x12
        0x9
        0x1b
        0x24
        0x24
    .end array-data
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 181
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->spriteTableOffsets:Ljava/util/Map;

    .line 182
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->frameListAddresses:Ljava/util/Map;

    .line 183
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->frameLayouts:Ljava/util/Map;

    .line 185
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$pieceCache$1;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$pieceCache$1;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->pieceCache:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$pieceCache$1;

    .line 188
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$compositeCache$1;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$compositeCache$1;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->compositeCache:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$compositeCache$1;

    .line 191
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$lastRendered$1;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$lastRendered$1;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->lastRendered:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$lastRendered$1;

    .line 194
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticNpcSources:Ljava/util/Map;

    .line 195
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v0, Ljava/util/Set;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticNpcs:Ljava/util/Set;

    .line 196
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticNpcSprites:Ljava/util/Map;

    .line 197
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticCompositeNpcSources:Ljava/util/Map;

    .line 198
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v0, Ljava/util/Set;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticCompositeNpcs:Ljava/util/Set;

    .line 200
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticCompositeNpcSprites:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;

    .line 9
    return-void
.end method

.method public static final synthetic access$getEWRAM$cp()Lkotlin/ranges/LongRange;
    .locals 1

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->EWRAM:Lkotlin/ranges/LongRange;

    return-object v0
.end method

.method public static final synthetic access$getIWRAM$cp()Lkotlin/ranges/LongRange;
    .locals 1

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->IWRAM:Lkotlin/ranges/LongRange;

    return-object v0
.end method

.method public static final synthetic access$getROM$cp()Lkotlin/ranges/LongRange;
    .locals 1

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    return-object v0
.end method

.method public static final synthetic access$getROM_STATIC_COMPOSITE_NPCS$cp()Ljava/util/Set;
    .locals 1

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM_STATIC_COMPOSITE_NPCS:Ljava/util/Set;

    return-object v0
.end method

.method public static final synthetic access$getROM_STATIC_SINGLE_PART_NPCS$cp()Ljava/util/Set;
    .locals 1

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM_STATIC_SINGLE_PART_NPCS:Ljava/util/Set;

    return-object v0
.end method

.method public static final synthetic access$getTOWNSPERSON_BODY_FRAMES$cp()[I
    .locals 1

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->TOWNSPERSON_BODY_FRAMES:[I

    return-object v0
.end method

.method public static final synthetic access$getTOWNSPERSON_DELAYED_TYPES$cp()Ljava/util/Set;
    .locals 1

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->TOWNSPERSON_DELAYED_TYPES:Ljava/util/Set;

    return-object v0
.end method

.method public static final synthetic access$getTOWNSPERSON_DIRECTION_FRAME_OFFSETS$cp()[I
    .locals 1

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->TOWNSPERSON_DIRECTION_FRAME_OFFSETS:[I

    return-object v0
.end method

.method public static final synthetic access$getTOWNSPERSON_HEAD_FRAMES$cp()[I
    .locals 1

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->TOWNSPERSON_HEAD_FRAMES:[I

    return-object v0
.end method

.method private final baseInstance(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;
    .locals 11
    .param p1, "$this$baseInstance"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .param p2, "layout"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;

    .line 1248
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;

    .line 1249
    nop

    .line 1250
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteOffsetX()I

    move-result v2

    .line 1251
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getZ()I

    move-result v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteOffsetY()I

    move-result v1

    add-int v3, v0, v1

    .line 1252
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getVramTile()I

    move-result v4

    .line 1253
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getPaletteBank()I

    move-result v5

    .line 1254
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFlipX()Z

    move-result v6

    .line 1255
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFlipY()Z

    move-result v7

    .line 1256
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getEightBpp()Z

    move-result v8

    .line 1257
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteOrientation()I

    move-result v9

    .line 1248
    move-object v0, v10

    move-object v1, p2

    invoke-direct/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;IIIIZZZI)V

    .line 1258
    return-object v10
.end method

.method private final buildActorBitmaps(Ljava/util/List;Ljava/util/Map;Ljava/util/Map;[BZ[BI)Ljava/util/Map;
    .locals 19
    .param p1, "actors"    # Ljava/util/List;
    .param p2, "extrasByActor"    # Ljava/util/Map;
    .param p3, "directLayouts"    # Ljava/util/Map;
    .param p4, "palettes"    # [B
    .param p5, "oneDimensional"    # Z
    .param p6, "vram"    # [B
    .param p7, "globalSpriteY"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;",
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            "+",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;",
            ">;[BZ[BI)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;"
        }
    .end annotation

    .line 1106
    move-object/from16 v8, p0

    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object v9

    move-object v10, v9

    .local v10, "$this$buildActorBitmaps_u24lambda_u24151":Ljava/util/Map;
    const/4 v11, 0x0

    .line 1107
    .local v11, "$i$a$-buildMap-MinishCapActorSpriteReader$buildActorBitmaps$1":I
    move-object/from16 v12, p1

    check-cast v12, Ljava/lang/Iterable;

    .local v12, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 2210
    .local v13, "$i$f$forEach":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_0
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .local v15, "element$iv":Ljava/lang/Object;
    move-object v7, v15

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v7, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/16 v16, 0x0

    .line 1108
    .local v16, "$i$a$-forEach-MinishCapActorSpriteReader$buildActorBitmaps$1$1":I
    invoke-direct {v8, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->visualKey(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ActorVisualKey;

    move-result-object v6

    .line 1109
    .local v6, "visualKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ActorVisualKey;
    nop

    .line 1110
    nop

    .line 1111
    move-object/from16 v5, p2

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/util/List;

    .line 1112
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getCustomFrameList()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    move-object/from16 v4, p3

    invoke-interface {v4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;

    .line 1113
    nop

    .line 1114
    nop

    .line 1115
    nop

    .line 1116
    nop

    .line 1109
    move-object/from16 v0, p0

    move-object v1, v7

    move-object/from16 v4, p4

    move/from16 v5, p5

    move/from16 v17, v11

    move-object v11, v6

    .end local v6    # "visualKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ActorVisualKey;
    .local v11, "visualKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ActorVisualKey;
    .local v17, "$i$a$-buildMap-MinishCapActorSpriteReader$buildActorBitmaps$1":I
    move-object/from16 v6, p6

    move-object/from16 v18, v7

    .end local v7    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .local v18, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->renderActor(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;[BZ[BI)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1117
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->lastRendered:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$lastRendered$1;

    invoke-virtual {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$lastRendered$1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    .line 1109
    :cond_0
    nop

    .line 1118
    .local v0, "rendered":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    if-eqz v0, :cond_1

    .line 1119
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->lastRendered:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$lastRendered$1;

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1, v11, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1120
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v10, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1122
    :cond_1
    nop

    .line 2210
    .end local v0    # "rendered":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .end local v11    # "visualKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ActorVisualKey;
    .end local v16    # "$i$a$-forEach-MinishCapActorSpriteReader$buildActorBitmaps$1$1":I
    .end local v18    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    move/from16 v11, v17

    .end local v15    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 2211
    .end local v17    # "$i$a$-buildMap-MinishCapActorSpriteReader$buildActorBitmaps$1":I
    .local v11, "$i$a$-buildMap-MinishCapActorSpriteReader$buildActorBitmaps$1":I
    :cond_2
    nop

    .line 1123
    .end local v12    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$forEach":I
    nop

    .line 1106
    .end local v10    # "$this$buildActorBitmaps_u24lambda_u24151":Ljava/util/Map;
    .end local v11    # "$i$a$-buildMap-MinishCapActorSpriteReader$buildActorBitmaps$1":I
    invoke-static {v9}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 1123
    return-object v0
.end method

.method private final composite(Ljava/util/List;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .locals 26
    .param p1, "placements"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;"
        }
    .end annotation

    .line 1217
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 1218
    :cond_0
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;

    .line 1694
    .local v2, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    const/4 v3, 0x0

    .line 1218
    .local v3, "$i$a$-minOf-MinishCapActorSpriteReader$composite$minX$1":I
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getX()I

    move-result v2

    .end local v2    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    .end local v3    # "$i$a$-minOf-MinishCapActorSpriteReader$composite$minX$1":I
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;

    .line 1694
    .local v3, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    const/4 v4, 0x0

    .line 1218
    .local v4, "$i$a$-minOf-MinishCapActorSpriteReader$composite$minX$1":I
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getX()I

    move-result v3

    .end local v3    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    .end local v4    # "$i$a$-minOf-MinishCapActorSpriteReader$composite$minX$1":I
    if-le v2, v3, :cond_1

    move v2, v3

    goto :goto_0

    :cond_2
    move v0, v2

    .line 1219
    .local v0, "minX":I
    move-object/from16 v2, p1

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_13

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;

    .line 1694
    .restart local v3    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    const/4 v4, 0x0

    .line 1219
    .local v4, "$i$a$-minOf-MinishCapActorSpriteReader$composite$minY$1":I
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getY()I

    move-result v3

    .end local v3    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    .end local v4    # "$i$a$-minOf-MinishCapActorSpriteReader$composite$minY$1":I
    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;

    .line 1694
    .local v4, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    const/4 v5, 0x0

    .line 1219
    .local v5, "$i$a$-minOf-MinishCapActorSpriteReader$composite$minY$1":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getY()I

    move-result v4

    .end local v4    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    .end local v5    # "$i$a$-minOf-MinishCapActorSpriteReader$composite$minY$1":I
    if-le v3, v4, :cond_3

    move v3, v4

    goto :goto_1

    :cond_4
    move v2, v3

    .line 1220
    .local v2, "minY":I
    move-object/from16 v3, p1

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;

    .line 1694
    .restart local v4    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    const/4 v5, 0x0

    .line 1220
    .local v5, "$i$a$-maxOf-MinishCapActorSpriteReader$composite$maxX$1":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getX()I

    move-result v6

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    add-int/2addr v6, v7

    .end local v4    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    .end local v5    # "$i$a$-maxOf-MinishCapActorSpriteReader$composite$maxX$1":I
    :cond_5
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;

    .line 1694
    .restart local v4    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    const/4 v5, 0x0

    .line 1220
    .restart local v5    # "$i$a$-maxOf-MinishCapActorSpriteReader$composite$maxX$1":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getX()I

    move-result v7

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v8

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    add-int v4, v7, v8

    .end local v4    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    .end local v5    # "$i$a$-maxOf-MinishCapActorSpriteReader$composite$maxX$1":I
    if-ge v6, v4, :cond_5

    move v6, v4

    goto :goto_2

    :cond_6
    move v3, v6

    .line 1221
    .local v3, "maxX":I
    move-object/from16 v4, p1

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_11

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;

    .line 1694
    .local v5, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    const/4 v6, 0x0

    .line 1221
    .local v6, "$i$a$-maxOf-MinishCapActorSpriteReader$composite$maxY$1":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getY()I

    move-result v7

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v8

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    add-int/2addr v7, v8

    .end local v5    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    .end local v6    # "$i$a$-maxOf-MinishCapActorSpriteReader$composite$maxY$1":I
    :cond_7
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;

    .line 1694
    .restart local v5    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    const/4 v6, 0x0

    .line 1221
    .restart local v6    # "$i$a$-maxOf-MinishCapActorSpriteReader$composite$maxY$1":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getY()I

    move-result v8

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    add-int v5, v8, v9

    .end local v5    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    .end local v6    # "$i$a$-maxOf-MinishCapActorSpriteReader$composite$maxY$1":I
    if-ge v7, v5, :cond_7

    move v7, v5

    goto :goto_3

    :cond_8
    move v11, v7

    .line 1222
    .local v11, "maxY":I
    sub-int v12, v3, v0

    .line 1223
    .local v12, "width":I
    sub-int v13, v11, v2

    .line 1224
    .local v13, "height":I
    const/16 v4, 0x101

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-gt v6, v12, :cond_9

    if-ge v12, v4, :cond_9

    move v7, v6

    goto :goto_4

    :cond_9
    move v7, v5

    :goto_4
    if-eqz v7, :cond_10

    if-gt v6, v13, :cond_a

    if-ge v13, v4, :cond_a

    move v5, v6

    :cond_a
    if-nez v5, :cond_b

    move-object/from16 v14, p0

    move/from16 v18, v3

    goto/16 :goto_8

    .line 1226
    :cond_b
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v4

    if-ne v4, v6, :cond_c

    .line 1227
    invoke-static/range {p1 .. p1}, Lkotlin/collections/CollectionsKt;->single(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;

    .line 1228
    .local v1, "only":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getX()I

    move-result v6

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getY()I

    move-result v7

    const/16 v9, 0x8

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v4, v14

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;-><init>(Landroid/graphics/Bitmap;IIZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v14

    .line 1230
    .end local v1    # "only":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    :cond_c
    move-object/from16 v4, p1

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 2257
    .local v5, "$i$f$map":I
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v4, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 2258
    .local v8, "$i$f$mapTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_5
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_d

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 2259
    .local v10, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v10

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;

    .local v14, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    const/4 v15, 0x0

    .line 1230
    .local v15, "$i$a$-map-MinishCapActorSpriteReader$composite$placementKeys$1":I
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$PlacementKey;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getX()I

    move-result v17

    move/from16 v18, v3

    .end local v3    # "maxX":I
    .local v18, "maxX":I
    sub-int v3, v17, v0

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getY()I

    move-result v17

    move-object/from16 v19, v4

    .end local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .local v19, "$this$map$iv":Ljava/lang/Iterable;
    sub-int v4, v17, v2

    move/from16 v17, v5

    .end local v5    # "$i$f$map":I
    .local v17, "$i$f$map":I
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-direct {v1, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$PlacementKey;-><init>(IILandroid/graphics/Bitmap;)V

    .line 2259
    .end local v14    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    .end local v15    # "$i$a$-map-MinishCapActorSpriteReader$composite$placementKeys$1":I
    invoke-interface {v6, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move/from16 v5, v17

    move/from16 v3, v18

    move-object/from16 v4, v19

    const/4 v1, 0x0

    goto :goto_5

    .line 2260
    .end local v10    # "item$iv$iv":Ljava/lang/Object;
    .end local v17    # "$i$f$map":I
    .end local v18    # "maxX":I
    .end local v19    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v3    # "maxX":I
    .restart local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v5    # "$i$f$map":I
    :cond_d
    move/from16 v18, v3

    move-object/from16 v19, v4

    move/from16 v17, v5

    .end local v3    # "maxX":I
    .end local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$map":I
    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapTo":I
    .restart local v17    # "$i$f$map":I
    .restart local v18    # "maxX":I
    .restart local v19    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v1, v6

    check-cast v1, Ljava/util/List;

    .line 2257
    nop

    .line 1230
    .end local v17    # "$i$f$map":I
    .end local v19    # "$this$map$iv":Ljava/lang/Iterable;
    nop

    .line 1231
    .local v1, "placementKeys":Ljava/util/List;
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;

    invoke-direct {v3, v12, v13, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;-><init>(IILjava/util/List;)V

    .line 1232
    .local v3, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;
    move-object/from16 v14, p0

    iget-object v4, v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->compositeCache:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$compositeCache$1;

    move-object v15, v4

    check-cast v15, Ljava/util/Map;

    .local v15, "$this$getOrPut$iv":Ljava/util/Map;
    const/16 v17, 0x0

    .line 2261
    .local v17, "$i$f$getOrPut":I
    invoke-interface {v15, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v19

    .line 2262
    .local v19, "value$iv":Ljava/lang/Object;
    if-nez v19, :cond_f

    .line 2263
    const/16 v20, 0x0

    .line 1233
    .local v20, "$i$a$-getOrPut-MinishCapActorSpriteReader$composite$1":I
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v12, v13, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    const-string v5, "createBitmap(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v10, v4

    .line 1234
    .local v10, "bitmap":Landroid/graphics/Bitmap;
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v10}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    move-object v9, v4

    .line 1236
    .local v9, "canvas":Landroid/graphics/Canvas;
    invoke-static/range {p1 .. p1}, Lkotlin/collections/CollectionsKt;->asReversed(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 2264
    .local v5, "$i$f$forEach":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;

    .local v8, "placement":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    const/16 v21, 0x0

    .line 1237
    .local v21, "$i$a$-forEach-MinishCapActorSpriteReader$composite$1$1":I
    nop

    .line 1238
    move-object/from16 v22, v1

    .end local v1    # "placementKeys":Ljava/util/List;
    .local v22, "placementKeys":Ljava/util/List;
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1239
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getX()I

    move-result v23

    move-object/from16 v24, v4

    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v24, "$this$forEach$iv":Ljava/lang/Iterable;
    sub-int v4, v23, v0

    int-to-float v4, v4

    .line 1240
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;->getY()I

    move-result v23

    move/from16 v25, v5

    .end local v5    # "$i$f$forEach":I
    .local v25, "$i$f$forEach":I
    sub-int v5, v23, v2

    int-to-float v5, v5

    .line 1241
    nop

    .line 1237
    move-object/from16 v23, v6

    const/4 v6, 0x0

    invoke-virtual {v9, v1, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1243
    nop

    .line 2264
    .end local v8    # "placement":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    .end local v21    # "$i$a$-forEach-MinishCapActorSpriteReader$composite$1$1":I
    move-object/from16 v1, v22

    move-object/from16 v6, v23

    move-object/from16 v4, v24

    move/from16 v5, v25

    .end local v7    # "element$iv":Ljava/lang/Object;
    goto :goto_6

    .line 2265
    .end local v22    # "placementKeys":Ljava/util/List;
    .end local v24    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v25    # "$i$f$forEach":I
    .restart local v1    # "placementKeys":Ljava/util/List;
    .restart local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v5    # "$i$f$forEach":I
    :cond_e
    move-object/from16 v22, v1

    move-object/from16 v24, v4

    move/from16 v25, v5

    .line 1244
    .end local v1    # "placementKeys":Ljava/util/List;
    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$forEach":I
    .restart local v22    # "placementKeys":Ljava/util/List;
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    const/16 v16, 0x8

    const/16 v21, 0x0

    const/4 v8, 0x0

    move-object v4, v1

    move-object v5, v10

    move v6, v0

    move v7, v2

    move-object/from16 v23, v9

    .end local v9    # "canvas":Landroid/graphics/Canvas;
    .local v23, "canvas":Landroid/graphics/Canvas;
    move/from16 v9, v16

    move-object/from16 v16, v10

    .end local v10    # "bitmap":Landroid/graphics/Bitmap;
    .local v16, "bitmap":Landroid/graphics/Bitmap;
    move-object/from16 v10, v21

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;-><init>(Landroid/graphics/Bitmap;IIZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 2263
    .end local v16    # "bitmap":Landroid/graphics/Bitmap;
    .end local v20    # "$i$a$-getOrPut-MinishCapActorSpriteReader$composite$1":I
    .end local v23    # "canvas":Landroid/graphics/Canvas;
    nop

    .line 2266
    .local v1, "answer$iv":Ljava/lang/Object;
    invoke-interface {v15, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2267
    nop

    .end local v1    # "answer$iv":Ljava/lang/Object;
    goto :goto_7

    .line 2269
    .end local v22    # "placementKeys":Ljava/util/List;
    .local v1, "placementKeys":Ljava/util/List;
    :cond_f
    move-object/from16 v22, v1

    .end local v1    # "placementKeys":Ljava/util/List;
    .restart local v22    # "placementKeys":Ljava/util/List;
    move-object/from16 v1, v19

    .line 2262
    :goto_7
    nop

    .end local v15    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v17    # "$i$f$getOrPut":I
    .end local v19    # "value$iv":Ljava/lang/Object;
    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    .line 1232
    return-object v1

    .line 1224
    .end local v18    # "maxX":I
    .end local v22    # "placementKeys":Ljava/util/List;
    .local v3, "maxX":I
    :cond_10
    move-object/from16 v14, p0

    move/from16 v18, v3

    .end local v3    # "maxX":I
    .restart local v18    # "maxX":I
    :goto_8
    const/4 v1, 0x0

    return-object v1

    .line 1221
    .end local v11    # "maxY":I
    .end local v12    # "width":I
    .end local v13    # "height":I
    .end local v18    # "maxX":I
    .restart local v3    # "maxX":I
    :cond_11
    new-instance v1, Ljava/util/NoSuchElementException;

    invoke-direct {v1}, Ljava/util/NoSuchElementException;-><init>()V

    throw v1

    .line 1220
    .end local v3    # "maxX":I
    :cond_12
    move-object/from16 v14, p0

    new-instance v1, Ljava/util/NoSuchElementException;

    invoke-direct {v1}, Ljava/util/NoSuchElementException;-><init>()V

    throw v1

    .line 1219
    .end local v2    # "minY":I
    :cond_13
    move-object/from16 v14, p0

    new-instance v1, Ljava/util/NoSuchElementException;

    invoke-direct {v1}, Ljava/util/NoSuchElementException;-><init>()V

    throw v1

    .line 1218
    .end local v0    # "minX":I
    :cond_14
    move-object/from16 v14, p0

    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method private final createPlacement(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;[BZ[B)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;
    .locals 31
    .param p1, "instance"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;
    .param p2, "part"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;
    .param p3, "palettes"    # [B
    .param p4, "oneDimensional"    # Z
    .param p5, "vram"    # [B

    .line 1267
    move-object/from16 v0, p0

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;->getFormat()I

    move-result v1

    ushr-int/lit8 v1, v1, 0x6

    and-int/lit8 v1, v1, 0x3

    .line 1268
    .local v1, "shape":I
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;->getFormat()I

    move-result v2

    ushr-int/lit8 v2, v2, 0x4

    and-int/lit8 v2, v2, 0x3

    .line 1269
    .local v2, "size":I
    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->oamDimensions(II)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x0

    if-nez v3, :cond_0

    return-object v4

    .line 1270
    .local v3, "dimensions":Lkotlin/Pair;
    :cond_0
    invoke-virtual {v3}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 1271
    .local v5, "width":I
    invoke-virtual {v3}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v21

    .line 1273
    .local v21, "height":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;->getBaseTile()I

    move-result v6

    and-int/lit16 v6, v6, 0x3ff

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;->getPalette()I

    move-result v7

    and-int/lit8 v7, v7, 0xf

    shl-int/lit8 v7, v7, 0xc

    or-int/2addr v6, v7

    .line 1274
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;->getSpriteOrientation()I

    move-result v7

    and-int/lit16 v7, v7, 0xc0

    shl-int/lit8 v7, v7, 0x4

    .line 1273
    or-int/2addr v6, v7

    .line 1275
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;->getAttr2Add()I

    move-result v7

    and-int/lit16 v7, v7, 0xff

    .line 1273
    add-int/2addr v6, v7

    .line 1276
    .local v6, "attr2":I
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;->getFormat()I

    move-result v7

    const/4 v8, 0x1

    and-int/2addr v7, v8

    if-eqz v7, :cond_1

    and-int/lit16 v6, v6, 0xfff

    .line 1277
    :cond_1
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;->getAttr2Add()I

    move-result v7

    const v9, 0xff00

    and-int/2addr v7, v9

    add-int/2addr v7, v6

    const v9, 0xffff

    and-int v15, v7, v9

    .line 1278
    .end local v6    # "attr2":I
    .local v15, "attr2":I
    and-int/lit16 v14, v15, 0x3ff

    .line 1279
    .local v14, "tile":I
    ushr-int/lit8 v6, v15, 0xc

    and-int/lit8 v22, v6, 0xf

    .line 1280
    .local v22, "palette":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;->getFlipX()Z

    move-result v6

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;->getFormat()I

    move-result v7

    and-int/lit8 v7, v7, 0x4

    const/4 v9, 0x0

    if-eqz v7, :cond_2

    move v7, v8

    goto :goto_0

    :cond_2
    move v7, v9

    :goto_0
    xor-int v23, v6, v7

    .line 1281
    .local v23, "flipX":Z
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;->getFlipY()Z

    move-result v6

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;->getFormat()I

    move-result v7

    and-int/lit8 v7, v7, 0x8

    if-eqz v7, :cond_3

    goto :goto_1

    :cond_3
    move v8, v9

    :goto_1
    xor-int v24, v6, v8

    .line 1282
    .local v24, "flipY":Z
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;->getAnchorX()I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;->getFlipX()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;->getDx()I

    move-result v7

    neg-int v7, v7

    sub-int/2addr v7, v5

    goto :goto_2

    :cond_4
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;->getDx()I

    move-result v7

    :goto_2
    add-int v13, v6, v7

    .line 1283
    .local v13, "x":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;->getAnchorY()I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;->getFlipY()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;->getDy()I

    move-result v7

    neg-int v7, v7

    sub-int v7, v7, v21

    goto :goto_3

    :cond_5
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;->getDy()I

    move-result v7

    :goto_3
    add-int v12, v6, v7

    .line 1284
    .local v12, "y":I
    new-instance v25, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;->getEightBpp()Z

    move-result v16

    const/16 v19, 0xe00

    const/16 v20, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v26, 0x0

    move-object/from16 v6, v25

    move v9, v5

    move/from16 v10, v21

    move v11, v14

    move/from16 v27, v12

    .end local v12    # "y":I
    .local v27, "y":I
    move/from16 v12, v22

    move/from16 v28, v13

    .end local v13    # "x":I
    .local v28, "x":I
    move/from16 v13, v23

    move/from16 v29, v14

    .end local v14    # "tile":I
    .local v29, "tile":I
    move/from16 v14, v24

    move/from16 v30, v15

    .end local v15    # "attr2":I
    .local v30, "attr2":I
    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move-object/from16 v18, v26

    invoke-direct/range {v6 .. v20}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;-><init>(IIIIIIZZZIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1285
    .local v6, "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    move-object/from16 v7, p3

    move/from16 v8, p4

    move-object/from16 v9, p5

    invoke-direct {v0, v6, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->decodeOamCached(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;[BZ[B)Landroid/graphics/Bitmap;

    move-result-object v10

    if-nez v10, :cond_6

    return-object v4

    :cond_6
    move-object v4, v10

    .line 1286
    .local v4, "bitmap":Landroid/graphics/Bitmap;
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;

    move/from16 v12, v27

    move/from16 v11, v28

    .end local v27    # "y":I
    .end local v28    # "x":I
    .local v11, "x":I
    .restart local v12    # "y":I
    invoke-direct {v10, v11, v12, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;-><init>(IILandroid/graphics/Bitmap;)V

    return-object v10
.end method

.method private final decodeOam(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;[BZ[B)Landroid/graphics/Bitmap;
    .locals 27
    .param p1, "entry"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    .param p2, "palettes"    # [B
    .param p3, "oneDimensional"    # Z
    .param p4, "vram"    # [B

    .line 1485
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getEightBpp()Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x2

    goto :goto_0

    :cond_0
    const/4 v3, 0x1

    .line 1486
    .local v3, "unitsPerTile":I
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getSourceWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x8

    .line 1487
    .local v6, "widthTiles":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getSourceHeight()I

    move-result v7

    div-int/lit8 v7, v7, 0x8

    .line 1488
    .local v7, "heightTiles":I
    const/16 v8, 0x20

    if-eqz p3, :cond_1

    mul-int v9, v6, v3

    goto :goto_1

    :cond_1
    move v9, v8

    .line 1489
    .local v9, "rowUnits":I
    :goto_1
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getEightBpp()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getTile()I

    move-result v10

    and-int/lit16 v10, v10, 0x3fe

    goto :goto_2

    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getTile()I

    move-result v10

    .line 1490
    .local v10, "startTile":I
    :goto_2
    mul-int/lit8 v11, v10, 0x20

    .line 1491
    .local v11, "start":I
    add-int/lit8 v12, v7, -0x1

    mul-int/2addr v12, v9

    mul-int v13, v6, v3

    add-int/2addr v12, v13

    mul-int/2addr v12, v8

    .line 1492
    .local v12, "span":I
    if-ltz v11, :cond_14

    add-int v13, v11, v12

    array-length v14, v2

    if-le v13, v14, :cond_3

    move/from16 v21, v3

    move/from16 v17, v6

    move/from16 v24, v7

    goto/16 :goto_d

    .line 1494
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getWidth()I

    move-result v13

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getHeight()I

    move-result v14

    mul-int/2addr v13, v14

    new-array v13, v13, [I

    .line 1495
    .local v13, "pixels":[I
    const/4 v14, 0x0

    .line 1496
    .local v14, "drewPixel":Z
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getAffine()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;

    move-result-object v15

    .line 1497
    .local v15, "affine":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;
    const/16 v16, 0x0

    .local v16, "y":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getHeight()I

    move-result v8

    move/from16 v5, v16

    .end local v16    # "y":I
    .local v5, "y":I
    :goto_3
    if-ge v5, v8, :cond_12

    const/16 v17, 0x0

    .local v17, "x":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getWidth()I

    move-result v4

    move/from16 v26, v17

    move/from16 v17, v6

    move/from16 v6, v26

    .local v6, "x":I
    .local v17, "widthTiles":I
    :goto_4
    if-ge v6, v4, :cond_11

    .line 1498
    const/16 v19, 0x0

    .line 1499
    .local v19, "sx":I
    const/16 v20, 0x0

    .line 1500
    .local v20, "sy":I
    if-eqz v15, :cond_8

    .line 1501
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getWidth()I

    move-result v21

    const/16 v18, 0x2

    div-int/lit8 v21, v21, 0x2

    sub-int v21, v6, v21

    .line 1502
    .local v21, "screenX":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getHeight()I

    move-result v22

    div-int/lit8 v22, v22, 0x2

    sub-int v22, v5, v22

    .line 1503
    .local v22, "screenY":I
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;->getPa()I

    move-result v23

    mul-int v23, v23, v21

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;->getPb()I

    move-result v24

    mul-int v24, v24, v22

    add-int v23, v23, v24

    shr-int/lit8 v23, v23, 0x8

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getSourceWidth()I

    move-result v24

    div-int/lit8 v24, v24, 0x2

    move/from16 v25, v4

    add-int v4, v23, v24

    .line 1504
    .end local v19    # "sx":I
    .local v4, "sx":I
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;->getPc()I

    move-result v19

    mul-int v19, v19, v21

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;->getPd()I

    move-result v23

    mul-int v23, v23, v22

    add-int v19, v19, v23

    shr-int/lit8 v19, v19, 0x8

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getSourceHeight()I

    move-result v23

    div-int/lit8 v23, v23, 0x2

    move/from16 v24, v7

    .end local v7    # "heightTiles":I
    .local v24, "heightTiles":I
    add-int v7, v19, v23

    .line 1505
    .end local v20    # "sy":I
    .local v7, "sy":I
    const/16 v19, 0x0

    if-ltz v4, :cond_4

    move/from16 v23, v8

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getSourceWidth()I

    move-result v8

    if-ge v4, v8, :cond_5

    const/4 v8, 0x1

    goto :goto_5

    :cond_4
    move/from16 v23, v8

    :cond_5
    move/from16 v8, v19

    :goto_5
    if-eqz v8, :cond_7

    if-ltz v7, :cond_6

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getSourceHeight()I

    move-result v8

    if-ge v7, v8, :cond_6

    const/16 v19, 0x1

    :cond_6
    if-nez v19, :cond_b

    .line 1506
    :cond_7
    move/from16 v21, v3

    const/16 v16, 0x1

    goto/16 :goto_b

    .line 1509
    .end local v4    # "sx":I
    .end local v21    # "screenX":I
    .end local v22    # "screenY":I
    .end local v24    # "heightTiles":I
    .local v7, "heightTiles":I
    .restart local v19    # "sx":I
    .restart local v20    # "sy":I
    :cond_8
    move/from16 v25, v4

    move/from16 v24, v7

    move/from16 v23, v8

    const/16 v18, 0x2

    .end local v7    # "heightTiles":I
    .restart local v24    # "heightTiles":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getFlipX()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getSourceWidth()I

    move-result v4

    const/4 v7, 0x1

    sub-int/2addr v4, v7

    sub-int/2addr v4, v6

    goto :goto_6

    :cond_9
    move v4, v6

    .line 1510
    .end local v19    # "sx":I
    .restart local v4    # "sx":I
    :goto_6
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getFlipY()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getSourceHeight()I

    move-result v7

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    sub-int/2addr v7, v5

    goto :goto_7

    :cond_a
    move v7, v5

    .line 1512
    .end local v20    # "sy":I
    .local v7, "sy":I
    :cond_b
    :goto_7
    div-int/lit8 v8, v7, 0x8

    mul-int/2addr v8, v9

    div-int/lit8 v19, v4, 0x8

    mul-int v19, v19, v3

    add-int v8, v8, v19

    .line 1513
    .local v8, "tileOffset":I
    and-int/lit8 v19, v7, 0x7

    mul-int/lit8 v19, v19, 0x8

    and-int/lit8 v20, v4, 0x7

    add-int v19, v19, v20

    .line 1514
    .local v19, "inTile":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getEightBpp()Z

    move-result v20

    if-eqz v20, :cond_c

    .line 1515
    mul-int/lit8 v20, v8, 0x20

    add-int v20, v11, v20

    add-int v20, v20, v19

    move/from16 v21, v3

    .end local v3    # "unitsPerTile":I
    .local v21, "unitsPerTile":I
    aget-byte v3, v2, v20

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v3

    goto :goto_9

    .line 1517
    .end local v21    # "unitsPerTile":I
    .restart local v3    # "unitsPerTile":I
    :cond_c
    move/from16 v21, v3

    .end local v3    # "unitsPerTile":I
    .restart local v21    # "unitsPerTile":I
    mul-int/lit8 v3, v8, 0x20

    add-int/2addr v3, v11

    div-int/lit8 v20, v19, 0x2

    add-int v3, v3, v20

    aget-byte v3, v2, v3

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v3

    .line 1518
    .local v3, "packed":I
    and-int/lit8 v20, v19, 0x1

    if-nez v20, :cond_d

    and-int/lit8 v20, v3, 0xf

    goto :goto_8

    :cond_d
    ushr-int/lit8 v20, v3, 0x4

    :goto_8
    move/from16 v3, v20

    .line 1514
    .end local v3    # "packed":I
    :goto_9
    nop

    .line 1520
    .local v3, "color":I
    if-eqz v3, :cond_f

    .line 1521
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getEightBpp()Z

    move-result v20

    if-eqz v20, :cond_e

    move/from16 v20, v3

    goto :goto_a

    :cond_e
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getPalette()I

    move-result v20

    mul-int/lit8 v20, v20, 0x10

    add-int v20, v20, v3

    .line 1522
    .local v20, "paletteIndex":I
    :goto_a
    mul-int/lit8 v22, v20, 0x2

    const/16 v16, 0x1

    add-int/lit8 v2, v22, 0x1

    move/from16 v22, v3

    .end local v3    # "color":I
    .local v22, "color":I
    array-length v3, v1

    if-ge v2, v3, :cond_10

    .line 1523
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getWidth()I

    move-result v2

    mul-int/2addr v2, v5

    add-int/2addr v2, v6

    mul-int/lit8 v3, v20, 0x2

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v3

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->gbaColor(I)I

    move-result v3

    aput v3, v13, v2

    .line 1524
    const/4 v14, 0x1

    goto :goto_b

    .line 1520
    .end local v20    # "paletteIndex":I
    .end local v22    # "color":I
    .restart local v3    # "color":I
    :cond_f
    move/from16 v22, v3

    const/16 v16, 0x1

    .line 1497
    .end local v3    # "color":I
    .end local v4    # "sx":I
    .end local v7    # "sy":I
    .end local v8    # "tileOffset":I
    .end local v19    # "inTile":I
    :cond_10
    :goto_b
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v2, p4

    move/from16 v3, v21

    move/from16 v8, v23

    move/from16 v7, v24

    move/from16 v4, v25

    goto/16 :goto_4

    .end local v21    # "unitsPerTile":I
    .end local v24    # "heightTiles":I
    .local v3, "unitsPerTile":I
    .local v7, "heightTiles":I
    :cond_11
    move/from16 v21, v3

    move/from16 v24, v7

    move/from16 v23, v8

    const/16 v16, 0x1

    const/16 v18, 0x2

    .end local v3    # "unitsPerTile":I
    .end local v6    # "x":I
    .end local v7    # "heightTiles":I
    .restart local v21    # "unitsPerTile":I
    .restart local v24    # "heightTiles":I
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v2, p4

    move/from16 v6, v17

    goto/16 :goto_3

    .end local v17    # "widthTiles":I
    .end local v21    # "unitsPerTile":I
    .end local v24    # "heightTiles":I
    .restart local v3    # "unitsPerTile":I
    .local v6, "widthTiles":I
    .restart local v7    # "heightTiles":I
    :cond_12
    move/from16 v21, v3

    move/from16 v17, v6

    move/from16 v24, v7

    .line 1528
    .end local v3    # "unitsPerTile":I
    .end local v5    # "y":I
    .end local v6    # "widthTiles":I
    .end local v7    # "heightTiles":I
    .restart local v17    # "widthTiles":I
    .restart local v21    # "unitsPerTile":I
    .restart local v24    # "heightTiles":I
    if-eqz v14, :cond_13

    .line 1529
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getWidth()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getHeight()I

    move-result v3

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v13, v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v8

    goto :goto_c

    .line 1531
    :cond_13
    const/4 v8, 0x0

    .line 1528
    :goto_c
    return-object v8

    .line 1492
    .end local v13    # "pixels":[I
    .end local v14    # "drewPixel":Z
    .end local v15    # "affine":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;
    .end local v17    # "widthTiles":I
    .end local v21    # "unitsPerTile":I
    .end local v24    # "heightTiles":I
    .restart local v3    # "unitsPerTile":I
    .restart local v6    # "widthTiles":I
    .restart local v7    # "heightTiles":I
    :cond_14
    move/from16 v21, v3

    move/from16 v17, v6

    move/from16 v24, v7

    .end local v3    # "unitsPerTile":I
    .end local v6    # "widthTiles":I
    .end local v7    # "heightTiles":I
    .restart local v17    # "widthTiles":I
    .restart local v21    # "unitsPerTile":I
    .restart local v24    # "heightTiles":I
    :goto_d
    const/4 v2, 0x0

    return-object v2
.end method

.method private final decodeOamCached(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;[BZ[B)Landroid/graphics/Bitmap;
    .locals 25
    .param p1, "entry"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    .param p2, "palettes"    # [B
    .param p3, "oneDimensional"    # Z
    .param p4, "vram"    # [B

    .line 1341
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    array-length v3, v2

    move-object/from16 v4, p1

    move/from16 v15, p3

    invoke-direct {v0, v4, v15, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->graphicsRange(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;ZI)Lkotlin/Pair;

    move-result-object v3

    const/16 v19, 0x0

    if-nez v3, :cond_0

    return-object v19

    .line 1342
    .local v3, "range":Lkotlin/Pair;
    :cond_0
    invoke-virtual {v3}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-virtual {v3}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    invoke-direct {v0, v2, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->rangeHash([BII)I

    move-result v20

    .line 1343
    .local v20, "graphicsHash":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getEightBpp()Z

    move-result v5

    const/16 v6, 0x20

    if-eqz v5, :cond_1

    const/4 v5, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getPalette()I

    move-result v5

    mul-int/2addr v5, v6

    :goto_0
    move v14, v5

    .line 1344
    .local v14, "paletteStart":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getEightBpp()Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v6, 0x200

    :cond_2
    move v13, v6

    .line 1345
    .local v13, "paletteSize":I
    add-int v5, v14, v13

    array-length v6, v1

    if-le v5, v6, :cond_3

    return-object v19

    .line 1346
    :cond_3
    new-instance v21, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$PieceBitmapKey;

    .line 1347
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getTile()I

    move-result v6

    .line 1348
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getWidth()I

    move-result v7

    .line 1349
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getHeight()I

    move-result v8

    .line 1350
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getPalette()I

    move-result v9

    .line 1351
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getFlipX()Z

    move-result v10

    .line 1352
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getFlipY()Z

    move-result v11

    .line 1353
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getEightBpp()Z

    move-result v12

    .line 1354
    nop

    .line 1355
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getSourceWidth()I

    move-result v16

    .line 1356
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getSourceHeight()I

    move-result v17

    .line 1357
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getAffine()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;

    move-result-object v18

    .line 1358
    nop

    .line 1359
    invoke-direct {v0, v1, v14, v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->rangeHash([BII)I

    move-result v22

    .line 1346
    move-object/from16 v5, v21

    move/from16 v23, v13

    .end local v13    # "paletteSize":I
    .local v23, "paletteSize":I
    move/from16 v13, p3

    move/from16 v24, v14

    .end local v14    # "paletteStart":I
    .local v24, "paletteStart":I
    move/from16 v14, v16

    move/from16 v15, v17

    move-object/from16 v16, v18

    move/from16 v17, v20

    move/from16 v18, v22

    invoke-direct/range {v5 .. v18}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$PieceBitmapKey;-><init>(IIIIZZZZIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;II)V

    .line 1361
    .local v5, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$PieceBitmapKey;
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->pieceCache:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$pieceCache$1;

    check-cast v6, Ljava/util/Map;

    .local v6, "$this$getOrPut$iv":Ljava/util/Map;
    const/4 v7, 0x0

    .line 2270
    .local v7, "$i$f$getOrPut":I
    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 2271
    .local v8, "value$iv":Ljava/lang/Object;
    if-nez v8, :cond_5

    .line 2272
    const/4 v9, 0x0

    .line 1362
    .local v9, "$i$a$-getOrPut-MinishCapActorSpriteReader$decodeOamCached$1":I
    invoke-direct/range {p0 .. p4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->decodeOam(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;[BZ[B)Landroid/graphics/Bitmap;

    move-result-object v10

    if-nez v10, :cond_4

    .line 1363
    return-object v19

    .line 2272
    .end local v9    # "$i$a$-getOrPut-MinishCapActorSpriteReader$decodeOamCached$1":I
    :cond_4
    move-object v9, v10

    .line 2273
    .local v9, "answer$iv":Ljava/lang/Object;
    invoke-interface {v6, v5, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2274
    nop

    .end local v9    # "answer$iv":Ljava/lang/Object;
    goto :goto_1

    .line 2276
    :cond_5
    move-object v9, v8

    .line 2271
    :goto_1
    nop

    .end local v6    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v7    # "$i$f$getOrPut":I
    .end local v8    # "value$iv":Ljava/lang/Object;
    check-cast v9, Landroid/graphics/Bitmap;

    .line 1361
    return-object v9
.end method

.method private final distanceTo(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;II)I
    .locals 4
    .param p1, "entry"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    .param p2, "x"    # I
    .param p3, "y"    # I

    .line 1391
    nop

    .line 1392
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getX()I

    move-result v0

    const/4 v1, 0x0

    if-ge p2, v0, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getX()I

    move-result v0

    sub-int/2addr v0, p2

    goto :goto_0

    .line 1393
    :cond_0
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getWidth()I

    move-result v2

    add-int/2addr v0, v2

    if-le p2, v0, :cond_1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getX()I

    move-result v0

    sub-int v0, p2, v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getWidth()I

    move-result v2

    sub-int/2addr v0, v2

    goto :goto_0

    .line 1394
    :cond_1
    move v0, v1

    .line 1391
    :goto_0
    nop

    .line 1396
    .local v0, "dx":I
    nop

    .line 1397
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getY()I

    move-result v2

    if-ge p3, v2, :cond_2

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getY()I

    move-result v1

    sub-int/2addr v1, p3

    goto :goto_1

    .line 1398
    :cond_2
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getY()I

    move-result v2

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getHeight()I

    move-result v3

    add-int/2addr v2, v3

    if-le p3, v2, :cond_3

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getY()I

    move-result v1

    sub-int v1, p3, v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getHeight()I

    move-result v2

    sub-int/2addr v1, v2

    goto :goto_1

    .line 1399
    :cond_3
    nop

    .line 1396
    :goto_1
    nop

    .line 1401
    .local v1, "dy":I
    add-int v2, v0, v1

    return v2
.end method

.method private final dormantNpcKey(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .locals 5
    .param p1, "$this$dormantNpcKey"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .line 1018
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .line 1019
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getId()I

    move-result v1

    .line 1020
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getType()I

    move-result v2

    .line 1021
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getType2()I

    move-result v3

    .line 1022
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getDelayedTimer()Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 1018
    :goto_0
    invoke-direct {v0, v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;-><init>(IIII)V

    .line 1023
    return-object v0
.end method

.method private final gbaColor(I)I
    .locals 3
    .param p1, "value"    # I

    .line 1558
    and-int/lit8 v0, p1, 0x1f

    mul-int/lit16 v0, v0, 0xff

    div-int/lit8 v0, v0, 0x1f

    .line 1559
    ushr-int/lit8 v1, p1, 0x5

    and-int/lit8 v1, v1, 0x1f

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x1f

    .line 1560
    ushr-int/lit8 v2, p1, 0xa

    and-int/lit8 v2, v2, 0x1f

    mul-int/lit16 v2, v2, 0xff

    div-int/lit8 v2, v2, 0x1f

    .line 1557
    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    .line 1561
    return v0
.end method

.method private final graphicsRange(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;ZI)Lkotlin/Pair;
    .locals 12
    .param p1, "entry"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    .param p2, "oneDimensional"    # Z
    .param p3, "vramSize"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;",
            "ZI)",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1368
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getEightBpp()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 1369
    .local v0, "unitsPerTile":I
    :goto_0
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getSourceWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x8

    .line 1370
    .local v2, "widthTiles":I
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getSourceHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x8

    .line 1371
    .local v3, "heightTiles":I
    const/16 v4, 0x20

    if-eqz p2, :cond_1

    mul-int v5, v2, v0

    goto :goto_1

    :cond_1
    move v5, v4

    .line 1372
    .local v5, "rowUnits":I
    :goto_1
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getEightBpp()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getTile()I

    move-result v6

    and-int/lit16 v6, v6, 0x3fe

    goto :goto_2

    :cond_2
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getTile()I

    move-result v6

    .line 1373
    .local v6, "startTile":I
    :goto_2
    add-int/lit8 v7, v3, -0x1

    mul-int/2addr v7, v5

    mul-int v8, v2, v0

    add-int/2addr v7, v8

    mul-int/2addr v7, v4

    .line 1374
    .local v7, "span":I
    mul-int/lit8 v4, v6, 0x20

    .line 1375
    .local v4, "start":I
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    move-object v9, v8

    .line 1694
    .local v9, "it":Lkotlin/Pair;
    const/4 v10, 0x0

    .line 1375
    .local v10, "$i$a$-takeIf-MinishCapActorSpriteReader$graphicsRange$1":I
    if-ltz v4, :cond_3

    if-lez v7, :cond_3

    add-int v11, v4, v7

    if-gt v11, p3, :cond_3

    goto :goto_3

    :cond_3
    const/4 v1, 0x0

    .end local v9    # "it":Lkotlin/Pair;
    .end local v10    # "$i$a$-takeIf-MinishCapActorSpriteReader$graphicsRange$1":I
    :goto_3
    if-eqz v1, :cond_4

    goto :goto_4

    :cond_4
    const/4 v8, 0x0

    :goto_4
    return-object v8
.end method

.method private final isHudPiece(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;)Z
    .locals 4
    .param p1, "entry"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;

    .line 1385
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getX()I

    move-result v0

    const/16 v1, 0x50

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getY()I

    move-result v0

    const/16 v1, 0x18

    if-lt v0, v1, :cond_4

    .line 1386
    :cond_0
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getX()I

    move-result v0

    const/16 v1, 0xa0

    if-le v0, v1, :cond_1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getY()I

    move-result v0

    const/16 v1, 0x40

    if-lt v0, v1, :cond_4

    .line 1387
    :cond_1
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getX()I

    move-result v0

    const/16 v1, 0xb8

    if-le v0, v1, :cond_2

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getY()I

    move-result v0

    const/16 v1, 0x80

    if-gt v0, v1, :cond_4

    .line 1388
    :cond_2
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getTile()I

    move-result v0

    const/16 v1, 0x210

    const/4 v3, 0x0

    if-gt v1, v0, :cond_3

    const/16 v1, 0x213

    if-ge v0, v1, :cond_3

    move v0, v2

    goto :goto_0

    :cond_3
    move v0, v3

    :goto_0
    if-eqz v0, :cond_5

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getWidth()I

    move-result v0

    const/16 v1, 0x8

    if-gt v0, v1, :cond_5

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getHeight()I

    move-result v0

    const/16 v1, 0x10

    if-gt v0, v1, :cond_5

    :cond_4
    goto :goto_1

    :cond_5
    move v2, v3

    :goto_1
    return v2
.end method

.method private final isReadableAddress(J)Z
    .locals 7
    .param p1, "address"    # J

    .line 1555
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->EWRAM:Lkotlin/ranges/LongRange;

    invoke-virtual {v0}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v1

    invoke-virtual {v0}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v3

    cmp-long v0, p1, v3

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-gtz v0, :cond_0

    cmp-long v0, v1, p1

    if-gtz v0, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v4

    :goto_0
    if-nez v0, :cond_4

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->IWRAM:Lkotlin/ranges/LongRange;

    invoke-virtual {v0}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v1

    invoke-virtual {v0}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v5

    cmp-long v0, p1, v5

    if-gtz v0, :cond_1

    cmp-long v0, v1, p1

    if-gtz v0, :cond_1

    move v0, v3

    goto :goto_1

    :cond_1
    move v0, v4

    :goto_1
    if-nez v0, :cond_4

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v0}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v1

    invoke-virtual {v0}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v5

    cmp-long v0, p1, v5

    if-gtz v0, :cond_2

    cmp-long v0, v1, p1

    if-gtz v0, :cond_2

    move v0, v3

    goto :goto_2

    :cond_2
    move v0, v4

    :goto_2
    if-eqz v0, :cond_3

    goto :goto_3

    :cond_3
    move v3, v4

    :cond_4
    :goto_3
    return v3
.end method

.method private final oamDimensions(II)Lkotlin/Pair;
    .locals 13
    .param p1, "shape"    # I
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1472
    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/16 v5, 0x40

    .line 1474
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 1472
    const/16 v7, 0x10

    .line 1474
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 1472
    const/16 v9, 0x8

    .line 1474
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 1472
    const/16 v11, 0x20

    .line 1474
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 1472
    packed-switch p1, :pswitch_data_0

    .line 1476
    const/4 v0, 0x0

    goto :goto_0

    .line 1475
    :pswitch_0
    new-array v4, v4, [Lkotlin/Pair;

    invoke-static {v10, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-static {v10, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v4, v2

    invoke-static {v8, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v4, v1

    invoke-static {v12, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v4, v0

    aget-object v0, v4, p2

    goto :goto_0

    .line 1474
    :pswitch_1
    new-array v4, v4, [Lkotlin/Pair;

    invoke-static {v8, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-static {v12, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v4, v2

    invoke-static {v12, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v4, v1

    invoke-static {v6, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v4, v0

    aget-object v0, v4, p2

    goto :goto_0

    .line 1473
    :pswitch_2
    filled-new-array {v9, v7, v11, v5}, [I

    move-result-object v0

    aget v0, v0, p2

    .line 1694
    .local v0, "it":I
    const/4 v1, 0x0

    .line 1473
    .local v1, "$i$a$-let-MinishCapActorSpriteReader$oamDimensions$1":I
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 1477
    .end local v0    # "it":I
    .end local v1    # "$i$a$-let-MinishCapActorSpriteReader$oamDimensions$1":I
    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final ownsTrackedAffineEntry(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;)Z
    .locals 3
    .param p1, "$this$ownsTrackedAffineEntry"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .param p2, "entry"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;

    .line 1412
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getKind()I

    move-result v0

    const/4 v1, 0x6

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getId()I

    move-result v0

    const/16 v1, 0x14

    if-ne v0, v1, :cond_2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getAffine()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1413
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getSourceWidth()I

    move-result v0

    const/16 v1, 0x20

    if-lt v0, v1, :cond_2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getSourceHeight()I

    move-result v0

    if-lt v0, v1, :cond_2

    .line 1414
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getPalette()I

    move-result v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getPaletteBank()I

    move-result v1

    if-ne v0, v1, :cond_2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getEightBpp()Z

    move-result v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getEightBpp()Z

    move-result v1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1415
    :cond_0
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getTile()I

    move-result v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getVramTile()I

    move-result v1

    sub-int/2addr v0, v1

    and-int/lit16 v0, v0, 0x3ff

    .line 1416
    .local v0, "tileDelta":I
    const/16 v1, 0x7f

    if-gt v0, v1, :cond_1

    const/4 v2, 0x1

    :cond_1
    return v2

    .line 1414
    .end local v0    # "tileDelta":I
    :cond_2
    :goto_0
    return v2
.end method

.method private final parseExtraParts(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;[B)Ljava/util/List;
    .locals 24
    .param p1, "actor"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .param p2, "bytes"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            "[B)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;",
            ">;"
        }
    .end annotation

    .line 1290
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getExtraSpriteIndex()I

    move-result v2

    .line 1291
    .local v2, "index":I
    if-gtz v2, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    return-object v3

    .line 1292
    :cond_0
    const/16 v3, 0x30

    const/4 v4, 0x0

    if-ge v2, v3, :cond_5

    if-nez v1, :cond_1

    goto/16 :goto_1

    .line 1293
    :cond_1
    mul-int/lit8 v3, v2, 0x40

    .line 1294
    .local v3, "base":I
    add-int/lit8 v5, v3, 0x40

    array-length v6, v1

    if-le v5, v6, :cond_2

    return-object v4

    .line 1295
    :cond_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v4

    move-object v5, v4

    .local v5, "$this$parseExtraParts_u24lambda_u24164":Ljava/util/List;
    const/4 v6, 0x0

    .line 1296
    .local v6, "$i$a$-buildList-MinishCapActorSpriteReader$parseExtraParts$1":I
    const/4 v7, 0x0

    :goto_0
    const/4 v8, 0x4

    if-ge v7, v8, :cond_3

    move v8, v7

    .local v8, "partIndex":I
    const/4 v9, 0x0

    .line 1297
    .local v9, "$i$a$-repeat-MinishCapActorSpriteReader$parseExtraParts$1$1":I
    mul-int/lit8 v10, v8, 0x10

    add-int/2addr v10, v3

    .line 1298
    .local v10, "offset":I
    aget-byte v11, v1, v10

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v11

    .line 1300
    .local v11, "status":I
    and-int/lit8 v12, v11, 0x1

    if-eqz v12, :cond_4

    .line 1301
    nop

    .line 1302
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;

    .line 1303
    nop

    .line 1304
    add-int/lit8 v12, v10, 0x1

    aget-byte v12, v1, v12

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v14

    .line 1305
    add-int/lit8 v12, v10, 0x2

    invoke-direct {v0, v1, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v16

    .line 1306
    add-int/lit8 v12, v10, 0x4

    aget-byte v12, v1, v12

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v17

    .line 1307
    add-int/lit8 v12, v10, 0x5

    aget-byte v12, v1, v12

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v12

    and-int/lit8 v18, v12, 0xf

    .line 1308
    add-int/lit8 v12, v10, 0x6

    aget-byte v19, v1, v12

    .line 1309
    add-int/lit8 v12, v10, 0x7

    aget-byte v20, v1, v12

    .line 1310
    add-int/lit8 v12, v10, 0x8

    aget-byte v12, v1, v12

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v21

    .line 1311
    add-int/lit8 v12, v10, 0xc

    invoke-direct {v0, v1, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u32([BI)J

    move-result-wide v22

    .line 1302
    move-object v12, v15

    move v13, v11

    move-object v0, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, v19

    move/from16 v19, v20

    move/from16 v20, v21

    move-wide/from16 v21, v22

    invoke-direct/range {v12 .. v22}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;-><init>(IIIIIIIIJ)V

    .line 1301
    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1314
    nop

    .line 1296
    .end local v8    # "partIndex":I
    .end local v9    # "$i$a$-repeat-MinishCapActorSpriteReader$parseExtraParts$1$1":I
    .end local v10    # "offset":I
    .end local v11    # "status":I
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p0

    goto :goto_0

    .line 1315
    :cond_3
    nop

    .line 1295
    .end local v5    # "$this$parseExtraParts_u24lambda_u24164":Ljava/util/List;
    .end local v6    # "$i$a$-buildList-MinishCapActorSpriteReader$parseExtraParts$1":I
    :cond_4
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 1292
    .end local v3    # "base":I
    :cond_5
    :goto_1
    return-object v4
.end method

.method private final parseFrameLayout([B)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .locals 12
    .param p1, "bytes"    # [B

    .line 1319
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 1320
    :cond_0
    invoke-static {p1}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v1

    .line 1321
    .local v1, "count":I
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-gt v3, v1, :cond_1

    const/16 v4, 0x41

    if-ge v1, v4, :cond_1

    move v4, v3

    goto :goto_0

    :cond_1
    move v4, v2

    :goto_0
    if-eqz v4, :cond_4

    mul-int/lit8 v4, v1, 0x5

    add-int/2addr v4, v3

    array-length v5, p1

    if-le v4, v5, :cond_2

    goto :goto_2

    .line 1322
    :cond_2
    nop

    .line 1323
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    :goto_1
    if-ge v2, v1, :cond_3

    move v4, v2

    .local v4, "index":I
    const/4 v5, 0x0

    .line 1324
    .local v5, "$i$a$-List-MinishCapActorSpriteReader$parseFrameLayout$1":I
    mul-int/lit8 v6, v4, 0x5

    add-int/2addr v6, v3

    .line 1325
    .local v6, "offset":I
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;

    .line 1326
    aget-byte v8, p1, v6

    .line 1327
    add-int/lit8 v9, v6, 0x1

    aget-byte v9, p1, v9

    .line 1328
    add-int/lit8 v10, v6, 0x2

    aget-byte v10, p1, v10

    invoke-direct {p0, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v10

    .line 1329
    add-int/lit8 v11, v6, 0x3

    invoke-direct {p0, p1, v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v11

    .line 1325
    invoke-direct {v7, v8, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;-><init>(IIII)V

    .line 1330
    nop

    .line 1323
    .end local v4    # "index":I
    .end local v5    # "$i$a$-List-MinishCapActorSpriteReader$parseFrameLayout$1":I
    .end local v6    # "offset":I
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    check-cast v0, Ljava/util/List;

    .line 1322
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;

    invoke-direct {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;-><init>(Ljava/util/List;)V

    return-object v2

    .line 1321
    :cond_4
    :goto_2
    return-object v0

    .line 1320
    .end local v1    # "count":I
    :cond_5
    return-object v0
.end method

.method private final parseOam([B)Ljava/util/List;
    .locals 37
    .param p1, "oam"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;",
            ">;"
        }
    .end annotation

    .line 1419
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v2

    move-object v3, v2

    .local v3, "$this$parseOam_u24lambda_u24168":Ljava/util/List;
    const/4 v4, 0x0

    .line 1420
    .local v4, "$i$a$-buildList-MinishCapActorSpriteReader$parseOam$1":I
    const/4 v5, 0x0

    .local v5, "index":I
    :goto_0
    const/16 v6, 0x80

    if-ge v5, v6, :cond_11

    .line 1421
    mul-int/lit8 v6, v5, 0x8

    .line 1422
    .local v6, "offset":I
    invoke-direct {v0, v1, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v7

    .line 1423
    .local v7, "a0":I
    add-int/lit8 v8, v6, 0x2

    invoke-direct {v0, v1, v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v8

    .line 1424
    .local v8, "a1":I
    add-int/lit8 v9, v6, 0x4

    invoke-direct {v0, v1, v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v9

    .line 1425
    .local v9, "a2":I
    ushr-int/lit8 v10, v7, 0x8

    const/4 v11, 0x3

    and-int/2addr v10, v11

    .line 1426
    .local v10, "affineMode":I
    const/4 v12, 0x2

    if-eq v10, v12, :cond_10

    ushr-int/lit8 v13, v7, 0xa

    and-int/2addr v13, v11

    if-ne v13, v12, :cond_0

    move-object/from16 v17, v2

    move/from16 v33, v4

    move/from16 v36, v5

    goto/16 :goto_a

    .line 1427
    :cond_0
    const/4 v14, 0x1

    if-eq v10, v14, :cond_2

    if-ne v10, v11, :cond_1

    goto :goto_1

    :cond_1
    const/4 v15, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    move v15, v14

    .line 1428
    .local v15, "isAffine":Z
    :goto_2
    ushr-int/lit8 v16, v7, 0xe

    and-int/lit8 v14, v16, 0x3

    ushr-int/lit8 v16, v8, 0xe

    and-int/lit8 v13, v16, 0x3

    invoke-direct {v0, v14, v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->oamDimensions(II)Lkotlin/Pair;

    move-result-object v13

    if-nez v13, :cond_3

    move-object/from16 v17, v2

    move/from16 v33, v4

    move/from16 v36, v5

    goto/16 :goto_a

    .line 1429
    .local v13, "sourceDimensions":Lkotlin/Pair;
    :cond_3
    if-ne v10, v11, :cond_4

    const/4 v14, 0x1

    goto :goto_3

    :cond_4
    const/4 v14, 0x0

    .line 1430
    .local v14, "doubleSize":Z
    :goto_3
    invoke-virtual {v13}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->intValue()I

    move-result v16

    if-eqz v14, :cond_5

    move/from16 v19, v12

    goto :goto_4

    :cond_5
    const/16 v19, 0x1

    :goto_4
    mul-int v16, v16, v19

    .line 1431
    .local v16, "width":I
    invoke-virtual {v13}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Ljava/lang/Number;

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Number;->intValue()I

    move-result v19

    if-eqz v14, :cond_6

    move/from16 v20, v12

    goto :goto_5

    :cond_6
    const/16 v20, 0x1

    :goto_5
    mul-int v19, v19, v20

    .line 1432
    .local v19, "height":I
    and-int/lit16 v11, v8, 0x1ff

    .line 1433
    .local v11, "x":I
    and-int/lit16 v12, v7, 0xff

    .line 1434
    .local v12, "y":I
    move/from16 v33, v4

    .end local v4    # "$i$a$-buildList-MinishCapActorSpriteReader$parseOam$1":I
    .local v33, "$i$a$-buildList-MinishCapActorSpriteReader$parseOam$1":I
    const/16 v4, 0x100

    if-lt v11, v4, :cond_7

    add-int/lit16 v11, v11, -0x200

    .line 1435
    :cond_7
    const/16 v4, 0xa0

    if-lt v12, v4, :cond_8

    add-int/lit16 v12, v12, -0x100

    .line 1438
    :cond_8
    if-eqz v14, :cond_9

    .line 1439
    invoke-virtual {v13}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Ljava/lang/Number;

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Number;->intValue()I

    move-result v22

    const/16 v21, 0x2

    div-int/lit8 v22, v22, 0x2

    sub-int v11, v11, v22

    .line 1440
    invoke-virtual {v13}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Ljava/lang/Number;

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Number;->intValue()I

    move-result v22

    div-int/lit8 v22, v22, 0x2

    sub-int v12, v12, v22

    .line 1442
    :cond_9
    const/16 v4, 0xf0

    if-ge v11, v4, :cond_f

    const/16 v4, 0xa0

    if-ge v12, v4, :cond_f

    add-int v4, v11, v16

    if-lez v4, :cond_f

    add-int v4, v12, v19

    if-gtz v4, :cond_a

    move-object/from16 v17, v2

    move/from16 v36, v5

    goto/16 :goto_a

    .line 1443
    :cond_a
    if-eqz v15, :cond_b

    .line 1444
    ushr-int/lit8 v4, v8, 0x9

    and-int/lit8 v4, v4, 0x1f

    .line 1449
    .local v4, "matrixIndex":I
    move/from16 v34, v6

    .end local v6    # "offset":I
    .local v34, "offset":I
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;

    move/from16 v35, v10

    move/from16 v18, v14

    const/4 v10, 0x0

    .end local v10    # "affineMode":I
    .end local v14    # "doubleSize":Z
    .local v18, "doubleSize":Z
    .local v35, "affineMode":I
    invoke-static {v4, v0, v1, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->parseOam$lambda$168$parameter(ILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;[BI)I

    move-result v14

    move-object/from16 v17, v2

    const/4 v10, 0x1

    invoke-static {v4, v0, v1, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->parseOam$lambda$168$parameter(ILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;[BI)I

    move-result v2

    const/4 v10, 0x2

    invoke-static {v4, v0, v1, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->parseOam$lambda$168$parameter(ILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;[BI)I

    move-result v10

    move/from16 v36, v5

    const/4 v5, 0x3

    .end local v5    # "index":I
    .local v36, "index":I
    invoke-static {v4, v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->parseOam$lambda$168$parameter(ILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;[BI)I

    move-result v5

    invoke-direct {v6, v14, v2, v10, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;-><init>(IIII)V

    move-object/from16 v32, v6

    .end local v4    # "matrixIndex":I
    goto :goto_6

    .line 1451
    .end local v18    # "doubleSize":Z
    .end local v34    # "offset":I
    .end local v35    # "affineMode":I
    .end local v36    # "index":I
    .restart local v5    # "index":I
    .restart local v6    # "offset":I
    .restart local v10    # "affineMode":I
    .restart local v14    # "doubleSize":Z
    :cond_b
    move-object/from16 v17, v2

    move/from16 v36, v5

    move/from16 v34, v6

    move/from16 v35, v10

    move/from16 v18, v14

    .end local v5    # "index":I
    .end local v6    # "offset":I
    .end local v10    # "affineMode":I
    .end local v14    # "doubleSize":Z
    .restart local v18    # "doubleSize":Z
    .restart local v34    # "offset":I
    .restart local v35    # "affineMode":I
    .restart local v36    # "index":I
    const/4 v2, 0x0

    move-object/from16 v32, v2

    .line 1443
    :goto_6
    nop

    .line 1453
    .local v32, "affine":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;
    nop

    .line 1454
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;

    .line 1455
    nop

    .line 1456
    nop

    .line 1457
    nop

    .line 1458
    nop

    .line 1459
    and-int/lit16 v4, v9, 0x3ff

    .line 1460
    ushr-int/lit8 v5, v9, 0xc

    and-int/lit8 v26, v5, 0xf

    .line 1461
    if-nez v15, :cond_c

    and-int/lit16 v5, v8, 0x1000

    if-eqz v5, :cond_c

    const/16 v27, 0x1

    goto :goto_7

    :cond_c
    const/16 v27, 0x0

    .line 1462
    :goto_7
    if-nez v15, :cond_d

    and-int/lit16 v5, v8, 0x2000

    if-eqz v5, :cond_d

    const/16 v28, 0x1

    goto :goto_8

    :cond_d
    const/16 v28, 0x0

    .line 1463
    :goto_8
    and-int/lit16 v5, v7, 0x2000

    if-eqz v5, :cond_e

    const/16 v29, 0x1

    goto :goto_9

    :cond_e
    const/16 v29, 0x0

    .line 1464
    :goto_9
    invoke-virtual {v13}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v30

    .line 1465
    invoke-virtual {v13}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v31

    .line 1466
    nop

    .line 1454
    move-object/from16 v20, v2

    move/from16 v21, v11

    move/from16 v22, v12

    move/from16 v23, v16

    move/from16 v24, v19

    move/from16 v25, v4

    invoke-direct/range {v20 .. v32}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;-><init>(IIIIIIZZZIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;)V

    .line 1453
    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .end local v7    # "a0":I
    .end local v8    # "a1":I
    .end local v9    # "a2":I
    .end local v11    # "x":I
    .end local v12    # "y":I
    .end local v13    # "sourceDimensions":Lkotlin/Pair;
    .end local v15    # "isAffine":Z
    .end local v16    # "width":I
    .end local v18    # "doubleSize":Z
    .end local v19    # "height":I
    .end local v32    # "affine":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;
    .end local v34    # "offset":I
    .end local v35    # "affineMode":I
    goto :goto_a

    .line 1442
    .end local v36    # "index":I
    .restart local v5    # "index":I
    .restart local v6    # "offset":I
    .restart local v7    # "a0":I
    .restart local v8    # "a1":I
    .restart local v9    # "a2":I
    .restart local v10    # "affineMode":I
    .restart local v11    # "x":I
    .restart local v12    # "y":I
    .restart local v13    # "sourceDimensions":Lkotlin/Pair;
    .restart local v14    # "doubleSize":Z
    .restart local v15    # "isAffine":Z
    .restart local v16    # "width":I
    .restart local v19    # "height":I
    :cond_f
    move-object/from16 v17, v2

    move/from16 v36, v5

    move/from16 v34, v6

    move/from16 v35, v10

    move/from16 v18, v14

    .end local v5    # "index":I
    .end local v6    # "offset":I
    .end local v10    # "affineMode":I
    .end local v14    # "doubleSize":Z
    .restart local v18    # "doubleSize":Z
    .restart local v34    # "offset":I
    .restart local v35    # "affineMode":I
    .restart local v36    # "index":I
    goto :goto_a

    .line 1426
    .end local v11    # "x":I
    .end local v12    # "y":I
    .end local v13    # "sourceDimensions":Lkotlin/Pair;
    .end local v15    # "isAffine":Z
    .end local v16    # "width":I
    .end local v18    # "doubleSize":Z
    .end local v19    # "height":I
    .end local v33    # "$i$a$-buildList-MinishCapActorSpriteReader$parseOam$1":I
    .end local v34    # "offset":I
    .end local v35    # "affineMode":I
    .end local v36    # "index":I
    .local v4, "$i$a$-buildList-MinishCapActorSpriteReader$parseOam$1":I
    .restart local v5    # "index":I
    .restart local v6    # "offset":I
    .restart local v10    # "affineMode":I
    :cond_10
    move-object/from16 v17, v2

    move/from16 v33, v4

    move/from16 v36, v5

    move/from16 v34, v6

    move/from16 v35, v10

    .line 1420
    .end local v4    # "$i$a$-buildList-MinishCapActorSpriteReader$parseOam$1":I
    .end local v5    # "index":I
    .end local v6    # "offset":I
    .end local v7    # "a0":I
    .end local v8    # "a1":I
    .end local v9    # "a2":I
    .end local v10    # "affineMode":I
    .restart local v33    # "$i$a$-buildList-MinishCapActorSpriteReader$parseOam$1":I
    .restart local v36    # "index":I
    :goto_a
    add-int/lit8 v5, v36, 0x1

    move-object/from16 v2, v17

    move/from16 v4, v33

    .end local v36    # "index":I
    .restart local v5    # "index":I
    goto/16 :goto_0

    .end local v33    # "$i$a$-buildList-MinishCapActorSpriteReader$parseOam$1":I
    .restart local v4    # "$i$a$-buildList-MinishCapActorSpriteReader$parseOam$1":I
    :cond_11
    move-object/from16 v17, v2

    .line 1470
    .end local v5    # "index":I
    nop

    .line 1419
    .end local v3    # "$this$parseOam_u24lambda_u24168":Ljava/util/List;
    .end local v4    # "$i$a$-buildList-MinishCapActorSpriteReader$parseOam$1":I
    invoke-static/range {v17 .. v17}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 1470
    return-object v2
.end method

.method private static final parseOam$lambda$168$parameter(ILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;[BI)I
    .locals 2
    .param p0, "matrixIndex"    # I
    .param p1, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;
    .param p2, "$oam"    # [B
    .param p3, "part"    # I

    .line 1446
    mul-int/lit8 v0, p0, 0x4

    add-int/2addr v0, p3

    mul-int/lit8 v0, v0, 0x8

    add-int/lit8 v0, v0, 0x6

    .line 1447
    .local v0, "parameterOffset":I
    invoke-direct {p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v1

    int-to-short v1, v1

    return v1
.end method

.method private final preloadFrameLayouts(Ljava/util/Set;)V
    .locals 35
    .param p1, "keys"    # Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;",
            ">;)V"
        }
    .end annotation

    .line 1051
    move-object/from16 v0, p0

    invoke-interface/range {p1 .. p1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 1053
    :cond_0
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$$ExternalSyntheticLambda0;-><init>()V

    .line 1054
    invoke-static {v1, v2}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 1055
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;)V

    invoke-static {v1, v2}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 1056
    invoke-static {v1}, Lkotlin/sequences/SequencesKt;->distinct(Lkotlin/sequences/Sequence;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 1057
    invoke-static {v1}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v1

    .line 1053
    nop

    .line 1058
    .local v1, "missingSprites":Ljava/util/List;
    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    const/4 v3, 0x4

    const/16 v4, 0xa

    const-wide/16 v6, 0x4

    const-wide/32 v8, 0x82f3d74

    if-nez v2, :cond_6

    .line 1059
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 2156
    .local v11, "$i$f$map":I
    new-instance v12, Ljava/util/ArrayList;

    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v12, Ljava/util/Collection;

    .local v12, "destination$iv$iv":Ljava/util/Collection;
    move-object v13, v2

    .local v13, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 2157
    .local v14, "$i$f$mapTo":I
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_0
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_1

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .line 2158
    .local v16, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v17, v16

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->intValue()I

    move-result v5

    .local v5, "spriteIndex":I
    const/16 v17, 0x0

    .line 1060
    .local v17, "$i$a$-map-MinishCapActorSpriteReader$preloadFrameLayouts$requests$1":I
    move/from16 v20, v11

    .end local v11    # "$i$f$map":I
    .local v20, "$i$f$map":I
    int-to-long v10, v5

    mul-long/2addr v10, v6

    add-long/2addr v10, v8

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    .line 2158
    .end local v5    # "spriteIndex":I
    .end local v17    # "$i$a$-map-MinishCapActorSpriteReader$preloadFrameLayouts$requests$1":I
    invoke-interface {v12, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move/from16 v11, v20

    goto :goto_0

    .line 2159
    .end local v16    # "item$iv$iv":Ljava/lang/Object;
    .end local v20    # "$i$f$map":I
    .restart local v11    # "$i$f$map":I
    :cond_1
    move/from16 v20, v11

    .end local v11    # "$i$f$map":I
    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .end local v13    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$mapTo":I
    .restart local v20    # "$i$f$map":I
    move-object/from16 v22, v12

    check-cast v22, Ljava/util/List;

    .line 2156
    nop

    .line 1059
    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v20    # "$i$f$map":I
    nop

    .line 1062
    .local v22, "requests":Ljava/util/List;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v25, 0x2

    const/16 v26, 0x0

    const-wide/16 v23, 0x0

    move-object/from16 v21, v2

    invoke-static/range {v21 .. v26}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    .line 1063
    .local v2, "replies":Ljava/util/Map;
    move-object v5, v1

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 2160
    .local v10, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    .local v13, "spriteIndex":I
    const/4 v14, 0x0

    .line 1064
    .local v14, "$i$a$-forEach-MinishCapActorSpriteReader$preloadFrameLayouts$1":I
    move-object/from16 v16, v5

    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v16, "$this$forEach$iv":Ljava/lang/Iterable;
    int-to-long v4, v13

    mul-long/2addr v4, v6

    add-long/2addr v4, v8

    .line 1065
    .local v4, "address":J
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-interface {v2, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [B

    if-eqz v15, :cond_4

    const/4 v3, 0x0

    invoke-direct {v0, v15, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u32([BI)J

    move-result-wide v23

    .line 1066
    .local v23, "relative":J
    add-long v25, v23, v8

    .line 1067
    .local v25, "table":J
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v3}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v27

    invoke-virtual {v3}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v29

    cmp-long v3, v25, v29

    if-gtz v3, :cond_2

    cmp-long v3, v27, v25

    if-gtz v3, :cond_2

    const/4 v3, 0x1

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    :goto_2
    if-eqz v3, :cond_3

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->spriteTableOffsets:Ljava/util/Map;

    invoke-interface {v6, v3, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1068
    :cond_3
    nop

    .line 2160
    .end local v4    # "address":J
    .end local v13    # "spriteIndex":I
    .end local v14    # "$i$a$-forEach-MinishCapActorSpriteReader$preloadFrameLayouts$1":I
    .end local v23    # "relative":J
    .end local v25    # "table":J
    :cond_4
    move-object/from16 v5, v16

    const/4 v3, 0x4

    const/16 v4, 0xa

    const-wide/16 v6, 0x4

    .end local v12    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 2161
    .end local v16    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    :cond_5
    move-object/from16 v16, v5

    .line 1071
    .end local v2    # "replies":Ljava/util/Map;
    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$forEach":I
    .end local v22    # "requests":Ljava/util/List;
    :cond_6
    move-object/from16 v2, p1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 2162
    .local v3, "$i$f$filter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 2163
    .local v6, "$i$f$filterTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_7
    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_9

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    .local v11, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    const/4 v12, 0x0

    .line 1071
    .local v12, "$i$a$-filter-MinishCapActorSpriteReader$preloadFrameLayouts$missingFramePointers$1":I
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->frameLayouts:Ljava/util/Map;

    invoke-interface {v13, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_8

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->frameListAddresses:Ljava/util/Map;

    invoke-interface {v13, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_8

    const/4 v11, 0x1

    goto :goto_4

    :cond_8
    const/4 v11, 0x0

    .line 2163
    .end local v11    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    .end local v12    # "$i$a$-filter-MinishCapActorSpriteReader$preloadFrameLayouts$missingFramePointers$1":I
    :goto_4
    if-eqz v11, :cond_7

    invoke-interface {v4, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 2164
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    :cond_9
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterTo":I
    check-cast v4, Ljava/util/List;

    .line 2162
    nop

    .line 1071
    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    move-object v2, v4

    .line 1072
    .local v2, "missingFramePointers":Ljava/util/List;
    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_12

    .line 1073
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 2165
    .local v5, "$i$f$mapNotNull":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v3

    .local v7, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 2173
    .local v10, "$i$f$mapNotNullTo":I
    move-object v11, v7

    .local v11, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 2174
    .local v12, "$i$f$forEach":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_5
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_c

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v15, v14

    .local v15, "element$iv$iv":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 2173
    .local v16, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v21, v15

    check-cast v21, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    .local v21, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    const/16 v22, 0x0

    .line 1074
    .local v22, "$i$a$-mapNotNull-MinishCapActorSpriteReader$preloadFrameLayouts$requests$2":I
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->spriteTableOffsets:Ljava/util/Map;

    invoke-virtual/range {v21 .. v21}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;->getSpriteIndex()I

    move-result v24

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    if-eqz v4, :cond_a

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    .line 1075
    .local v8, "relative":J
    const-wide/32 v24, 0x82f3d74

    add-long v29, v8, v24

    invoke-virtual/range {v21 .. v21}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;->getFrameIndex()I

    move-result v4

    move-object/from16 v24, v3

    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v24, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    int-to-long v3, v4

    const-wide/16 v27, 0x4

    mul-long v3, v3, v27

    add-long v29, v29, v3

    invoke-static/range {v29 .. v30}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    move-object/from16 v20, v1

    const/4 v4, 0x4

    .end local v1    # "missingSprites":Ljava/util/List;
    .local v20, "missingSprites":Ljava/util/List;
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    goto :goto_6

    .line 1074
    .end local v8    # "relative":J
    .end local v20    # "missingSprites":Ljava/util/List;
    .end local v24    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v1    # "missingSprites":Ljava/util/List;
    .restart local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_a
    move-object/from16 v20, v1

    move-object/from16 v24, v3

    const/4 v4, 0x4

    .end local v1    # "missingSprites":Ljava/util/List;
    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v20    # "missingSprites":Ljava/util/List;
    .restart local v24    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 2173
    .end local v21    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    .end local v22    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$preloadFrameLayouts$requests$2":I
    :goto_6
    if-eqz v1, :cond_b

    .line 2175
    .local v1, "it$iv$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 2173
    .local v3, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v6, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2174
    .end local v1    # "it$iv$iv":Ljava/lang/Object;
    .end local v3    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v15    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_b
    move-object/from16 v1, v20

    move-object/from16 v3, v24

    const-wide/32 v8, 0x82f3d74

    .end local v14    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_5

    .line 2176
    .end local v20    # "missingSprites":Ljava/util/List;
    .end local v24    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v1, "missingSprites":Ljava/util/List;
    .local v3, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_c
    move-object/from16 v20, v1

    move-object/from16 v24, v3

    .line 2177
    .end local v1    # "missingSprites":Ljava/util/List;
    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v11    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$forEach":I
    .restart local v20    # "missingSprites":Ljava/util/List;
    .restart local v24    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapNotNullTo":I
    move-object/from16 v30, v6

    check-cast v30, Ljava/util/List;

    .line 2165
    nop

    .line 1073
    .end local v5    # "$i$f$mapNotNull":I
    .end local v24    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .line 1077
    .local v30, "requests":Ljava/util/List;
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v33, 0x2

    const/16 v34, 0x0

    const-wide/16 v31, 0x0

    move-object/from16 v29, v1

    invoke-static/range {v29 .. v34}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    .line 1078
    .local v1, "replies":Ljava/util/Map;
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 2178
    .local v4, "$i$f$forEach":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_11

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    .local v7, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    const/4 v8, 0x0

    .line 1079
    .local v8, "$i$a$-forEach-MinishCapActorSpriteReader$preloadFrameLayouts$2":I
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->spriteTableOffsets:Ljava/util/Map;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;->getSpriteIndex()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    if-eqz v9, :cond_10

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    .line 1080
    .local v9, "spriteRelative":J
    const-wide/32 v11, 0x82f3d74

    add-long v13, v9, v11

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;->getFrameIndex()I

    move-result v11

    int-to-long v11, v11

    const-wide/16 v15, 0x4

    mul-long/2addr v11, v15

    add-long/2addr v13, v11

    .line 1081
    .local v13, "pointerAddress":J
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v1, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    if-eqz v11, :cond_f

    const/4 v12, 0x0

    invoke-direct {v0, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u32([BI)J

    move-result-wide v21

    .line 1082
    .local v21, "frameRelative":J
    const-wide/32 v24, 0x82f3d74

    add-long v26, v21, v24

    .line 1083
    .local v26, "listAddress":J
    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v11}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v28

    invoke-virtual {v11}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v31

    cmp-long v11, v26, v31

    if-gtz v11, :cond_d

    cmp-long v11, v28, v26

    if-gtz v11, :cond_d

    const/4 v11, 0x1

    goto :goto_8

    :cond_d
    move v11, v12

    :goto_8
    if-eqz v11, :cond_e

    invoke-static/range {v26 .. v27}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->frameListAddresses:Ljava/util/Map;

    invoke-interface {v12, v7, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1084
    :cond_e
    goto :goto_9

    .line 1081
    .end local v21    # "frameRelative":J
    .end local v26    # "listAddress":J
    :cond_f
    const-wide/32 v24, 0x82f3d74

    goto :goto_9

    .line 1079
    .end local v9    # "spriteRelative":J
    .end local v13    # "pointerAddress":J
    :cond_10
    const-wide/16 v15, 0x4

    const-wide/32 v24, 0x82f3d74

    .line 2178
    .end local v7    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    .end local v8    # "$i$a$-forEach-MinishCapActorSpriteReader$preloadFrameLayouts$2":I
    :goto_9
    nop

    .end local v6    # "element$iv":Ljava/lang/Object;
    goto :goto_7

    .line 2179
    :cond_11
    goto :goto_a

    .line 1072
    .end local v3    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$forEach":I
    .end local v20    # "missingSprites":Ljava/util/List;
    .end local v30    # "requests":Ljava/util/List;
    .local v1, "missingSprites":Ljava/util/List;
    :cond_12
    move-object/from16 v20, v1

    .line 1087
    .end local v1    # "missingSprites":Ljava/util/List;
    .restart local v20    # "missingSprites":Ljava/util/List;
    :goto_a
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 2180
    .local v3, "$i$f$filter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v1

    .local v5, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 2181
    .local v6, "$i$f$filterTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_13
    :goto_b
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_14

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    .local v9, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    const/4 v10, 0x0

    .line 1087
    .local v10, "$i$a$-filter-MinishCapActorSpriteReader$preloadFrameLayouts$missingLayouts$1":I
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->frameLayouts:Ljava/util/Map;

    invoke-interface {v11, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    .line 2181
    .end local v9    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    .end local v10    # "$i$a$-filter-MinishCapActorSpriteReader$preloadFrameLayouts$missingLayouts$1":I
    if-nez v11, :cond_13

    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 2182
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    :cond_14
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterTo":I
    check-cast v4, Ljava/util/List;

    .line 2180
    nop

    .end local v1    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    check-cast v4, Ljava/lang/Iterable;

    .line 1087
    move-object v1, v4

    .local v1, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 2183
    .local v3, "$i$f$mapNotNull":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .restart local v4    # "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v1

    .local v5, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 2191
    .local v6, "$i$f$mapNotNullTo":I
    move-object v7, v5

    .local v7, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 2192
    .local v8, "$i$f$forEach":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_c
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_17

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    .local v11, "element$iv$iv":Ljava/lang/Object;
    const/4 v12, 0x0

    .line 2191
    .local v12, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object v13, v11

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    .local v13, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    const/4 v14, 0x0

    .line 1088
    .local v14, "$i$a$-mapNotNull-MinishCapActorSpriteReader$preloadFrameLayouts$missingLayouts$2":I
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->frameListAddresses:Ljava/util/Map;

    invoke-interface {v15, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Long;

    if-eqz v15, :cond_15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->longValue()J

    move-result-wide v15

    .line 1694
    .local v15, "it":J
    const/16 v18, 0x0

    .line 1088
    .local v18, "$i$a$-let-MinishCapActorSpriteReader$preloadFrameLayouts$missingLayouts$2$1":I
    move-object/from16 v19, v1

    .end local v1    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v19, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v13, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .end local v15    # "it":J
    .end local v18    # "$i$a$-let-MinishCapActorSpriteReader$preloadFrameLayouts$missingLayouts$2$1":I
    goto :goto_d

    .end local v19    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v1    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_15
    move-object/from16 v19, v1

    .end local v1    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v19    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 2191
    .end local v13    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    .end local v14    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$preloadFrameLayouts$missingLayouts$2":I
    :goto_d
    if-eqz v1, :cond_16

    .line 2193
    .local v1, "it$iv$iv":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 2191
    .local v13, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2192
    .end local v1    # "it$iv$iv":Ljava/lang/Object;
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    .end local v12    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v13    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_16
    move-object/from16 v1, v19

    .end local v10    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_c

    .line 2194
    .end local v19    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v1, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_17
    move-object/from16 v19, v1

    .line 2195
    .end local v1    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v7    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$forEach":I
    .restart local v19    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapNotNullTo":I
    move-object v1, v4

    check-cast v1, Ljava/util/List;

    .line 2183
    nop

    .line 1087
    .end local v3    # "$i$f$mapNotNull":I
    .end local v19    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .line 1090
    .local v1, "missingLayouts":Ljava/util/List;
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_18

    return-void

    .line 1091
    :cond_18
    move-object v3, v1

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 2196
    .local v4, "$i$f$map":I
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v3, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v3

    .local v6, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 2197
    .local v7, "$i$f$mapTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_e
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_19

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 2198
    .local v9, "item$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lkotlin/Pair;

    .local v10, "it":Lkotlin/Pair;
    const/4 v11, 0x0

    .line 1091
    .local v11, "$i$a$-map-MinishCapActorSpriteReader$preloadFrameLayouts$requests$3":I
    invoke-virtual {v10}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v12

    const/16 v13, 0x141

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v12, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    .line 2198
    .end local v10    # "it":Lkotlin/Pair;
    .end local v11    # "$i$a$-map-MinishCapActorSpriteReader$preloadFrameLayouts$requests$3":I
    invoke-interface {v5, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 2199
    .end local v9    # "item$iv$iv":Ljava/lang/Object;
    :cond_19
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapTo":I
    check-cast v5, Ljava/util/List;

    .line 2196
    nop

    .end local v3    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$map":I
    check-cast v5, Ljava/lang/Iterable;

    .line 1091
    move-object v3, v5

    .local v3, "$this$distinctBy$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 2200
    .local v4, "$i$f$distinctBy":I
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 2201
    .local v5, "set$iv":Ljava/util/HashSet;
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 2202
    .local v6, "list$iv":Ljava/util/ArrayList;
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_1a
    :goto_f
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1b

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 2203
    .local v8, "e$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lkotlin/Pair;

    .local v9, "it":Lkotlin/Pair;
    const/4 v10, 0x0

    .line 1091
    .local v10, "$i$a$-distinctBy-MinishCapActorSpriteReader$preloadFrameLayouts$requests$4":I
    invoke-virtual {v9}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    .end local v9    # "it":Lkotlin/Pair;
    .end local v10    # "$i$a$-distinctBy-MinishCapActorSpriteReader$preloadFrameLayouts$requests$4":I
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    .line 2203
    nop

    .line 2204
    .local v9, "key$iv":Ljava/lang/Object;
    invoke-virtual {v5, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1a

    .line 2205
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 2207
    .end local v8    # "e$iv":Ljava/lang/Object;
    .end local v9    # "key$iv":Ljava/lang/Object;
    :cond_1b
    move-object v12, v6

    check-cast v12, Ljava/util/List;

    .line 1091
    .end local v3    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$distinctBy":I
    .end local v5    # "set$iv":Ljava/util/HashSet;
    .end local v6    # "list$iv":Ljava/util/ArrayList;
    nop

    .line 1092
    .local v12, "requests":Ljava/util/List;
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v15, 0x2

    const/16 v16, 0x0

    const-wide/16 v13, 0x0

    invoke-static/range {v11 .. v16}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    .line 1093
    .local v3, "replies":Ljava/util/Map;
    move-object v4, v1

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 2208
    .local v5, "$i$f$forEach":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_10
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lkotlin/Pair;

    const/4 v9, 0x0

    .line 1093
    .local v9, "$i$a$-forEach-MinishCapActorSpriteReader$preloadFrameLayouts$3":I
    invoke-virtual {v8}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    .local v10, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    invoke-virtual {v8}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->longValue()J

    move-result-wide v13

    .line 1094
    .local v13, "address":J
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->parseFrameLayout([B)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;

    move-result-object v8

    if-eqz v8, :cond_1c

    .line 1694
    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    const/4 v11, 0x0

    .line 1094
    .local v11, "$i$a$-let-MinishCapActorSpriteReader$preloadFrameLayouts$3$1":I
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->frameLayouts:Ljava/util/Map;

    invoke-interface {v15, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1095
    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .end local v11    # "$i$a$-let-MinishCapActorSpriteReader$preloadFrameLayouts$3$1":I
    :cond_1c
    nop

    .line 2208
    .end local v9    # "$i$a$-forEach-MinishCapActorSpriteReader$preloadFrameLayouts$3":I
    .end local v10    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    .end local v13    # "address":J
    nop

    .end local v7    # "element$iv":Ljava/lang/Object;
    goto :goto_10

    .line 2209
    :cond_1d
    nop

    .line 1096
    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$forEach":I
    return-void
.end method

.method private static final preloadFrameLayouts$lambda$136(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;)I
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1054
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;->getSpriteIndex()I

    move-result v0

    return v0
.end method

.method private static final preloadFrameLayouts$lambda$137(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;I)Z
    .locals 2
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;
    .param p1, "it"    # I

    .line 1055
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->spriteTableOffsets:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private final rangeHash([BII)I
    .locals 5
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I
    .param p3, "count"    # I

    .line 1379
    const/4 v0, 0x1

    .line 1380
    .local v0, "hash":I
    move v1, p2

    .local v1, "index":I
    add-int v2, p2, p3

    :goto_0
    if-ge v1, v2, :cond_0

    mul-int/lit8 v3, v0, 0x1f

    aget-byte v4, p1, v1

    add-int v0, v3, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1381
    .end local v1    # "index":I
    :cond_0
    return v0
.end method

.method public static synthetic readFrame$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;Ljava/util/List;IIIILjava/util/Map;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;
    .locals 7

    .line 218
    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_0

    .line 224
    const/4 p6, 0x0

    move-object v6, p6

    goto :goto_0

    .line 218
    :cond_0
    move-object v6, p6

    :goto_0
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->readFrame(Ljava/util/List;IIIILjava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;

    move-result-object p0

    return-object p0
.end method

.method private static final readFrame$lambda$1(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)Z
    .locals 2
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 232
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getExtraSpriteIndex()I

    move-result v0

    if-gez v0, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getCustomFrameList()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->isReadableAddress(J)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final readFrame$lambda$16$lambda$13(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;Ljava/util/Map$Entry;)Z
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;
    .param p1, "$entry"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;

    const-string v0, "<destruct>"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 294
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .line 295
    .local p2, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    invoke-direct {p0, p2, p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ownsTrackedAffineEntry(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;)Z

    move-result v0

    return v0
.end method

.method private static final readFrame$lambda$2(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)J
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 233
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getCustomFrameList()J

    move-result-wide v0

    return-wide v0
.end method

.method private final renderActor(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;[BZ[BI)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .locals 32
    .param p1, "actor"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .param p2, "extraParts"    # Ljava/util/List;
    .param p3, "directLayout"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .param p4, "palettes"    # [B
    .param p5, "oneDimensional"    # Z
    .param p6, "vram"    # [B
    .param p7, "globalSpriteY"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;",
            "[BZ[BI)",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;"
        }
    .end annotation

    .line 1134
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    .line 1135
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getExtraSpriteIndex()I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_1

    .line 1136
    if-nez p3, :cond_0

    return-object v1

    :cond_0
    move-object/from16 v0, p3

    .line 1137
    .local v0, "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    invoke-direct {v6, v7, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->baseInstance(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .end local v0    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    goto/16 :goto_6

    .line 1139
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getExtraSpriteIndex()I

    move-result v0

    if-nez v0, :cond_4

    .line 1140
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteIndex()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFrameIndex()I

    move-result v2

    invoke-direct {v6, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->validFrame(II)Z

    move-result v0

    if-nez v0, :cond_2

    return-object v1

    .line 1141
    :cond_2
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->frameLayouts:Ljava/util/Map;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteIndex()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFrameIndex()I

    move-result v4

    invoke-direct {v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;-><init>(II)V

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;

    if-nez v0, :cond_3

    return-object v1

    .line 1142
    .restart local v0    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    :cond_3
    invoke-direct {v6, v7, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->baseInstance(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .end local v0    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    goto/16 :goto_6

    .line 1146
    :cond_4
    if-nez p2, :cond_5

    return-object v1

    .line 1147
    :cond_5
    move-object/from16 v0, p2

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 2212
    .local v2, "$i$f$mapNotNull":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 2220
    .local v5, "$i$f$mapNotNullTo":I
    move-object v8, v4

    .local v8, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 2221
    .local v9, "$i$f$forEach":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_10

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    .local v12, "element$iv$iv":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 2220
    .local v13, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object v14, v12

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;

    .local v14, "part":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;
    const/4 v15, 0x0

    .line 1148
    .local v15, "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderActor$instances$1":I
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getStatus()I

    move-result v16

    and-int/lit8 v16, v16, 0x2

    if-eqz v16, :cond_9

    .line 1149
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getEntityPointer()J

    move-result-wide v16

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v18

    cmp-long v16, v16, v18

    if-nez v16, :cond_8

    .line 1150
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteIndex()I

    move-result v1

    move-object/from16 v17, v0

    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v17, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFrameIndex()I

    move-result v0

    invoke-direct {v6, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->validFrame(II)Z

    move-result v0

    if-nez v0, :cond_6

    move/from16 v18, v2

    move-object/from16 v19, v4

    goto :goto_1

    .line 1151
    :cond_6
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->frameLayouts:Ljava/util/Map;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    move/from16 v18, v2

    .end local v2    # "$i$f$mapNotNull":I
    .local v18, "$i$f$mapNotNull":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteIndex()I

    move-result v2

    move-object/from16 v19, v4

    .end local v4    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .local v19, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFrameIndex()I

    move-result v4

    invoke-direct {v1, v2, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;-><init>(II)V

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;

    if-nez v0, :cond_7

    .line 1152
    move/from16 v30, v5

    const/4 v1, 0x0

    goto/16 :goto_5

    .line 1153
    .local v0, "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    :cond_7
    invoke-direct {v6, v7, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->baseInstance(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;

    move-result-object v20

    .line 1154
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getZ()I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteOffsetY()I

    move-result v2

    add-int/2addr v1, v2

    add-int v23, v1, p7

    .line 1153
    const/16 v30, 0x1fb

    const/16 v31, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    invoke-static/range {v20 .. v31}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;->copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;IIIIZZZIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;

    move-result-object v1

    move/from16 v30, v5

    goto/16 :goto_5

    .line 1149
    .end local v17    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v18    # "$i$f$mapNotNull":I
    .end local v19    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v2    # "$i$f$mapNotNull":I
    .restart local v4    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    :cond_8
    move-object/from16 v17, v0

    move/from16 v18, v2

    move-object/from16 v19, v4

    .line 1150
    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$mapNotNull":I
    .end local v4    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v17    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v18    # "$i$f$mapNotNull":I
    .restart local v19    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    :goto_1
    move/from16 v30, v5

    const/4 v1, 0x0

    goto/16 :goto_5

    .line 1157
    .end local v17    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v18    # "$i$f$mapNotNull":I
    .end local v19    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v2    # "$i$f$mapNotNull":I
    .restart local v4    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    :cond_9
    move-object/from16 v17, v0

    move/from16 v18, v2

    move-object/from16 v19, v4

    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$mapNotNull":I
    .end local v4    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v17    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v18    # "$i$f$mapNotNull":I
    .restart local v19    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getSpriteIndex()I

    move-result v0

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getFrameIndex()I

    move-result v1

    invoke-direct {v6, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->validFrame(II)Z

    move-result v0

    if-nez v0, :cond_a

    move/from16 v30, v5

    const/4 v1, 0x0

    goto/16 :goto_5

    .line 1158
    :cond_a
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->frameLayouts:Ljava/util/Map;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getSpriteIndex()I

    move-result v2

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getFrameIndex()I

    move-result v4

    invoke-direct {v1, v2, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;-><init>(II)V

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v21, v0

    check-cast v21, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;

    if-nez v21, :cond_b

    .line 1159
    move/from16 v30, v5

    const/4 v1, 0x0

    goto/16 :goto_5

    .line 1160
    .local v21, "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    :cond_b
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFlipX()Z

    move-result v0

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getFlags()I

    move-result v1

    const/4 v2, 0x1

    and-int/2addr v1, v2

    const/4 v4, 0x0

    if-eqz v1, :cond_c

    move v1, v2

    goto :goto_2

    :cond_c
    move v1, v4

    :goto_2
    xor-int/2addr v0, v1

    .line 1161
    .local v0, "flipX":Z
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFlipY()Z

    move-result v1

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getFlags()I

    move-result v20

    and-int/lit8 v20, v20, 0x2

    if-eqz v20, :cond_d

    goto :goto_3

    :cond_d
    move v2, v4

    :goto_3
    xor-int/2addr v1, v2

    .line 1162
    .local v1, "flipY":Z
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;

    .line 1163
    nop

    .line 1164
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteOffsetX()I

    move-result v4

    if-eqz v0, :cond_e

    move/from16 v30, v5

    .end local v5    # "$i$f$mapNotNullTo":I
    .local v30, "$i$f$mapNotNullTo":I
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getDx()I

    move-result v5

    neg-int v5, v5

    goto :goto_4

    .end local v30    # "$i$f$mapNotNullTo":I
    .restart local v5    # "$i$f$mapNotNullTo":I
    :cond_e
    move/from16 v30, v5

    .end local v5    # "$i$f$mapNotNullTo":I
    .restart local v30    # "$i$f$mapNotNullTo":I
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getDx()I

    move-result v5

    :goto_4
    add-int v22, v4, v5

    .line 1167
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getZ()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteOffsetY()I

    move-result v5

    add-int/2addr v4, v5

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getDy()I

    move-result v5

    add-int v23, v4, v5

    .line 1168
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getVramTile()I

    move-result v4

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getTileOffset()I

    move-result v5

    add-int/2addr v4, v5

    and-int/lit16 v4, v4, 0x3ff

    .line 1169
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getPalette()I

    move-result v25

    .line 1170
    nop

    .line 1171
    nop

    .line 1172
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getEightBpp()Z

    move-result v28

    .line 1173
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteOrientation()I

    move-result v29

    .line 1162
    move-object/from16 v20, v2

    move/from16 v24, v4

    move/from16 v26, v0

    move/from16 v27, v1

    invoke-direct/range {v20 .. v29}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;IIIIZZZI)V

    .line 1174
    move-object v1, v2

    .line 2220
    .end local v0    # "flipX":Z
    .end local v1    # "flipY":Z
    .end local v14    # "part":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;
    .end local v15    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderActor$instances$1":I
    .end local v21    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    :goto_5
    if-eqz v1, :cond_f

    move-object v0, v1

    .line 2222
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 2220
    .local v1, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v3, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2221
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v1    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    .end local v13    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_f
    move-object/from16 v0, v17

    move/from16 v2, v18

    move-object/from16 v4, v19

    move/from16 v5, v30

    const/4 v1, 0x0

    .end local v11    # "element$iv$iv$iv":Ljava/lang/Object;
    goto/16 :goto_0

    .line 2223
    .end local v17    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v18    # "$i$f$mapNotNull":I
    .end local v19    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v30    # "$i$f$mapNotNullTo":I
    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v2    # "$i$f$mapNotNull":I
    .restart local v4    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v5    # "$i$f$mapNotNullTo":I
    :cond_10
    move-object/from16 v17, v0

    move/from16 v18, v2

    move-object/from16 v19, v4

    move/from16 v30, v5

    .line 2224
    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$mapNotNull":I
    .end local v4    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapNotNullTo":I
    .end local v8    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$forEach":I
    .restart local v17    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v18    # "$i$f$mapNotNull":I
    .restart local v19    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v30    # "$i$f$mapNotNullTo":I
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v19    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v30    # "$i$f$mapNotNullTo":I
    move-object v0, v3

    check-cast v0, Ljava/util/List;

    .line 2212
    nop

    .line 1134
    .end local v17    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v18    # "$i$f$mapNotNull":I
    :goto_6
    move-object v8, v0

    .line 1178
    .local v8, "instances":Ljava/util/List;
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x0

    return-object v0

    .line 1180
    :cond_11
    move-object v9, v8

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$flatMap$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 2225
    .local v10, "$i$f$flatMap":I
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .local v0, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v9

    .local v11, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    move-object v12, v0

    .end local v0    # "destination$iv$iv":Ljava/util/Collection;
    .local v12, "destination$iv$iv":Ljava/util/Collection;
    const/4 v13, 0x0

    .line 2226
    .local v13, "$i$f$flatMapTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_7
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 2227
    .local v15, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v16, v15

    check-cast v16, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;

    .local v16, "instance":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;
    const/16 v17, 0x0

    .line 1181
    .local v17, "$i$a$-flatMap-MinishCapActorSpriteReader$renderActor$placements$1":I
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;->getLayout()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;->getParts()Ljava/util/List;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Ljava/lang/Iterable;

    .local v18, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/16 v19, 0x0

    .line 2228
    .local v19, "$i$f$mapNotNull":I
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v5, v0

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v20, v18

    .local v20, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/16 v21, 0x0

    .line 2236
    .local v21, "$i$f$mapNotNullTo":I
    move-object/from16 v22, v20

    .local v22, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v23, 0x0

    .line 2237
    .local v23, "$i$f$forEach":I
    invoke-interface/range {v22 .. v22}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v24

    :goto_8
    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v25

    .local v25, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v26, v25

    .local v26, "element$iv$iv":Ljava/lang/Object;
    const/16 v27, 0x0

    .line 2236
    .local v27, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v28, v26

    check-cast v28, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;

    .local v28, "part":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;
    const/16 v29, 0x0

    .line 1182
    .local v29, "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderActor$placements$1$1":I
    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move-object/from16 v2, v28

    move-object/from16 v3, p4

    move/from16 v4, p5

    move-object v7, v5

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->createPlacement(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;[BZ[B)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;

    move-result-object v0

    .line 2236
    .end local v28    # "part":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;
    .end local v29    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderActor$placements$1$1":I
    if-eqz v0, :cond_12

    .line 2238
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 2236
    .restart local v1    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v7, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2237
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v1    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v26    # "element$iv$iv":Ljava/lang/Object;
    .end local v27    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_12
    move-object v5, v7

    move-object/from16 v7, p1

    .end local v25    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_8

    .line 2239
    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v5    # "destination$iv$iv":Ljava/util/Collection;
    :cond_13
    move-object v7, v5

    .line 2240
    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v22    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$forEach":I
    .restart local v7    # "destination$iv$iv":Ljava/util/Collection;
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v20    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$mapNotNullTo":I
    move-object v0, v7

    check-cast v0, Ljava/util/List;

    .line 2228
    nop

    .end local v18    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$mapNotNull":I
    check-cast v0, Ljava/lang/Iterable;

    .line 1183
    nop

    .line 2227
    .end local v16    # "instance":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;
    .end local v17    # "$i$a$-flatMap-MinishCapActorSpriteReader$renderActor$placements$1":I
    nop

    .line 2241
    .local v0, "list$iv$iv":Ljava/lang/Iterable;
    invoke-static {v12, v0}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    move-object/from16 v7, p1

    goto :goto_7

    .line 2243
    .end local v0    # "list$iv$iv":Ljava/lang/Iterable;
    .end local v15    # "element$iv$iv":Ljava/lang/Object;
    :cond_14
    nop

    .end local v11    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .end local v13    # "$i$f$flatMapTo":I
    move-object v0, v12

    check-cast v0, Ljava/util/List;

    .line 2225
    nop

    .line 1180
    .end local v9    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$flatMap":I
    nop

    .line 1185
    .local v0, "placements":Ljava/util/List;
    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->composite(Ljava/util/List;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-result-object v1

    return-object v1
.end method

.method private final renderDormantCompositeNpcs(Ljava/util/List;[BZ)Ljava/util/Map;
    .locals 40
    .param p1, "actors"    # Ljava/util/List;
    .param p2, "palettes"    # [B
    .param p3, "oneDimensional"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;[BZ)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;"
        }
    .end annotation

    .line 413
    move-object/from16 v7, p0

    move-object/from16 v8, p2

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1798
    .local v1, "$i$f$filter":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1799
    .local v4, "$i$f$filterTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v6

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v11, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/4 v12, 0x0

    .line 414
    .local v12, "$i$a$-filter-MinishCapActorSpriteReader$renderDormantCompositeNpcs$candidates$1":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getKind()I

    move-result v13

    const/4 v14, 0x7

    if-ne v13, v14, :cond_1

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getGraphicsInitialized()Z

    move-result v13

    if-nez v13, :cond_1

    .line 415
    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM_STATIC_COMPOSITE_NPCS:Ljava/util/Set;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getId()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v13, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    const/4 v9, 0x1

    goto :goto_1

    :cond_1
    const/4 v9, 0x0

    .line 1799
    .end local v11    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v12    # "$i$a$-filter-MinishCapActorSpriteReader$renderDormantCompositeNpcs$candidates$1":I
    :goto_1
    if-eqz v9, :cond_0

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1800
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterTo":I
    check-cast v2, Ljava/util/List;

    .line 1798
    nop

    .line 413
    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter":I
    move-object v11, v2

    .line 417
    .local v11, "candidates":Ljava/util/List;
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 419
    :cond_3
    move-object v0, v11

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1801
    .local v1, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1802
    .local v5, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 1803
    .local v12, "item$iv$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v13, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/4 v14, 0x0

    .line 419
    .local v14, "$i$a$-map-MinishCapActorSpriteReader$renderDormantCompositeNpcs$keys$1":I
    invoke-direct {v7, v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->dormantNpcKey(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    move-result-object v13

    .line 1803
    .end local v13    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v14    # "$i$a$-map-MinishCapActorSpriteReader$renderDormantCompositeNpcs$keys$1":I
    invoke-interface {v2, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1804
    .end local v12    # "item$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    check-cast v2, Ljava/util/List;

    .line 1801
    nop

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$map":I
    check-cast v2, Ljava/lang/Iterable;

    .line 419
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v12

    .line 420
    .local v12, "keys":Ljava/util/List;
    invoke-direct {v7, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->resolveStaticCompositeNpcSources(Ljava/util/List;)V

    .line 421
    nop

    .line 422
    move-object v0, v12

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$flatMap$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1805
    .local v1, "$i$f$flatMap":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1806
    .local v5, "$i$f$flatMapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 1807
    .local v13, "element$iv$iv":Ljava/lang/Object;
    move-object v15, v13

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v15, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    const/16 v16, 0x0

    .line 423
    .local v16, "$i$a$-flatMap-MinishCapActorSpriteReader$renderDormantCompositeNpcs$1":I
    iget-object v9, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticCompositeNpcSources:Ljava/util/Map;

    invoke-interface {v9, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;

    if-eqz v9, :cond_5

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;->getParts()Ljava/util/List;

    move-result-object v14

    goto :goto_4

    :cond_5
    const/4 v14, 0x0

    :goto_4
    if-nez v14, :cond_6

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v14

    :cond_6
    move-object v9, v14

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 1808
    .local v14, "$i$f$map":I
    new-instance v10, Ljava/util/ArrayList;

    move-object/from16 v19, v0

    .end local v0    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .local v19, "$this$flatMap$iv":Ljava/lang/Iterable;
    invoke-static {v9, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {v10, v0}, Ljava/util/ArrayList;-><init>(I)V

    move-object v0, v10

    check-cast v0, Ljava/util/Collection;

    .local v0, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v9

    .local v10, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v20, 0x0

    .line 1809
    .local v20, "$i$f$mapTo":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_5
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_7

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v22

    .line 1810
    .local v22, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v23, v22

    check-cast v23, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;

    .local v23, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;
    const/16 v24, 0x0

    .line 423
    .local v24, "$i$a$-map-MinishCapActorSpriteReader$renderDormantCompositeNpcs$1$1":I
    invoke-virtual/range {v23 .. v23}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;->getFrameKey()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    move-result-object v3

    .line 1810
    .end local v23    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;
    .end local v24    # "$i$a$-map-MinishCapActorSpriteReader$renderDormantCompositeNpcs$1$1":I
    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/16 v3, 0xa

    goto :goto_5

    .line 1811
    .end local v22    # "item$iv$iv":Ljava/lang/Object;
    :cond_7
    nop

    .end local v0    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v20    # "$i$f$mapTo":I
    check-cast v0, Ljava/util/List;

    .line 1808
    nop

    .end local v9    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$map":I
    check-cast v0, Ljava/lang/Iterable;

    .line 423
    nop

    .line 1807
    .end local v15    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v16    # "$i$a$-flatMap-MinishCapActorSpriteReader$renderDormantCompositeNpcs$1":I
    nop

    .line 1812
    .local v0, "list$iv$iv":Ljava/lang/Iterable;
    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    move-object/from16 v0, v19

    const/16 v3, 0xa

    goto :goto_3

    .line 1814
    .end local v13    # "element$iv$iv":Ljava/lang/Object;
    .end local v19    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .local v0, "$this$flatMap$iv":Ljava/lang/Iterable;
    :cond_8
    move-object/from16 v19, v0

    .end local v0    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$flatMapTo":I
    .restart local v19    # "$this$flatMap$iv":Ljava/lang/Iterable;
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 1805
    nop

    .end local v1    # "$i$f$flatMap":I
    .end local v19    # "$this$flatMap$iv":Ljava/lang/Iterable;
    check-cast v0, Ljava/lang/Iterable;

    .line 424
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    .line 421
    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->preloadFrameLayouts(Ljava/util/Set;)V

    .line 427
    move-object v0, v12

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1815
    .local v1, "$i$f$mapNotNull":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1823
    .local v4, "$i$f$mapNotNullTo":I
    move-object v5, v3

    .local v5, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1824
    .local v6, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_6
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_10

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v15, v10

    .local v15, "element$iv$iv":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 1823
    .local v16, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object v14, v15

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v14, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    const/16 v20, 0x0

    .line 428
    .local v20, "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderDormantCompositeNpcs$renderKeys$1":I
    iget-object v13, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticCompositeNpcSources:Ljava/util/Map;

    invoke-interface {v13, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;

    if-nez v13, :cond_9

    move-object/from16 v26, v0

    move/from16 v36, v1

    move-object/from16 v29, v3

    move/from16 v30, v4

    const/4 v1, 0x0

    move/from16 v4, p3

    goto/16 :goto_b

    .line 429
    .local v13, "source":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;
    :cond_9
    const/16 v22, 0x0

    .line 430
    .local v22, "paletteHash":I
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;->getParts()Ljava/util/List;

    move-result-object v23

    check-cast v23, Ljava/lang/Iterable;

    .local v23, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/16 v24, 0x0

    .line 1825
    .local v24, "$i$f$mapNotNull":I
    new-instance v25, Ljava/util/ArrayList;

    invoke-direct/range {v25 .. v25}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v26, v0

    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v26, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    move-object/from16 v0, v25

    check-cast v0, Ljava/util/Collection;

    .local v0, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v25, v23

    .local v25, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/16 v27, 0x0

    .line 1833
    .local v27, "$i$f$mapNotNullTo":I
    move-object/from16 v28, v25

    .local v28, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v29, 0x0

    .line 1834
    .local v29, "$i$f$forEach":I
    invoke-interface/range {v28 .. v28}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v30

    :goto_7
    invoke-interface/range {v30 .. v30}, Ljava/util/Iterator;->hasNext()Z

    move-result v31

    if-eqz v31, :cond_b

    invoke-interface/range {v30 .. v30}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v31

    .local v31, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v32, v31

    .local v32, "element$iv$iv":Ljava/lang/Object;
    const/16 v33, 0x0

    .line 1833
    .local v33, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v34, v32

    check-cast v34, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;

    .local v34, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;
    const/16 v35, 0x0

    .line 430
    .local v35, "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderDormantCompositeNpcs$renderKeys$1$1":I
    invoke-virtual/range {v34 .. v34}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;->getLivePaletteBank()Ljava/lang/Integer;

    move-result-object v34

    .line 1833
    .end local v34    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;
    .end local v35    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderDormantCompositeNpcs$renderKeys$1$1":I
    if-eqz v34, :cond_a

    move-object/from16 v35, v34

    .line 1835
    .local v35, "it$iv$iv":Ljava/lang/Object;
    const/16 v34, 0x0

    .line 1833
    .local v34, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    move/from16 v36, v1

    move-object/from16 v1, v35

    .end local v35    # "it$iv$iv":Ljava/lang/Object;
    .local v1, "it$iv$iv":Ljava/lang/Object;
    .local v36, "$i$f$mapNotNull":I
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .end local v1    # "it$iv$iv":Ljava/lang/Object;
    .end local v34    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    goto :goto_8

    .end local v36    # "$i$f$mapNotNull":I
    .local v1, "$i$f$mapNotNull":I
    :cond_a
    move/from16 v36, v1

    .line 1834
    .end local v1    # "$i$f$mapNotNull":I
    .end local v32    # "element$iv$iv":Ljava/lang/Object;
    .end local v33    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .restart local v36    # "$i$f$mapNotNull":I
    :goto_8
    move/from16 v1, v36

    .end local v31    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_7

    .line 1836
    .end local v36    # "$i$f$mapNotNull":I
    .restart local v1    # "$i$f$mapNotNull":I
    :cond_b
    move/from16 v36, v1

    .line 1837
    .end local v1    # "$i$f$mapNotNull":I
    .end local v28    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v29    # "$i$f$forEach":I
    .restart local v36    # "$i$f$mapNotNull":I
    nop

    .end local v0    # "destination$iv$iv":Ljava/util/Collection;
    .end local v25    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v27    # "$i$f$mapNotNullTo":I
    check-cast v0, Ljava/util/List;

    .line 1825
    nop

    .end local v23    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v24    # "$i$f$mapNotNull":I
    check-cast v0, Ljava/lang/Iterable;

    .line 430
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->sorted(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1838
    .local v1, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v23

    move-object/from16 v24, v0

    move/from16 v0, v22

    .end local v22    # "paletteHash":I
    .local v0, "paletteHash":I
    .local v24, "$this$forEach$iv":Ljava/lang/Iterable;
    :goto_9
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_e

    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v22

    .local v22, "element$iv":Ljava/lang/Object;
    move-object/from16 v25, v22

    check-cast v25, Ljava/lang/Number;

    invoke-virtual/range {v25 .. v25}, Ljava/lang/Number;->intValue()I

    move-result v25

    .local v25, "bank":I
    const/16 v27, 0x0

    .line 431
    .local v27, "$i$a$-forEach-MinishCapActorSpriteReader$renderDormantCompositeNpcs$renderKeys$1$2":I
    move/from16 v28, v1

    .end local v1    # "$i$f$forEach":I
    .local v28, "$i$f$forEach":I
    mul-int/lit8 v1, v25, 0x20

    .line 432
    .local v1, "start":I
    if-ltz v1, :cond_d

    move-object/from16 v29, v3

    .end local v3    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .local v29, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    add-int/lit8 v3, v1, 0x20

    move/from16 v30, v4

    .end local v4    # "$i$f$mapNotNullTo":I
    .local v30, "$i$f$mapNotNullTo":I
    array-length v4, v8

    if-le v3, v4, :cond_c

    goto :goto_a

    .line 433
    :cond_c
    mul-int/lit8 v3, v0, 0x1f

    add-int v3, v3, v25

    .line 434
    .end local v0    # "paletteHash":I
    .local v3, "paletteHash":I
    mul-int/lit8 v0, v3, 0x1f

    const/16 v4, 0x20

    invoke-direct {v7, v8, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->rangeHash([BII)I

    move-result v31

    add-int v0, v0, v31

    .line 435
    .end local v3    # "paletteHash":I
    .restart local v0    # "paletteHash":I
    nop

    .line 1838
    .end local v1    # "start":I
    .end local v25    # "bank":I
    .end local v27    # "$i$a$-forEach-MinishCapActorSpriteReader$renderDormantCompositeNpcs$renderKeys$1$2":I
    move/from16 v1, v28

    move-object/from16 v3, v29

    move/from16 v4, v30

    .end local v22    # "element$iv":Ljava/lang/Object;
    goto :goto_9

    .line 432
    .end local v29    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v30    # "$i$f$mapNotNullTo":I
    .restart local v1    # "start":I
    .local v3, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$f$mapNotNullTo":I
    .restart local v22    # "element$iv":Ljava/lang/Object;
    .restart local v25    # "bank":I
    .restart local v27    # "$i$a$-forEach-MinishCapActorSpriteReader$renderDormantCompositeNpcs$renderKeys$1$2":I
    :cond_d
    move-object/from16 v29, v3

    move/from16 v30, v4

    .end local v3    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNullTo":I
    .restart local v29    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v30    # "$i$f$mapNotNullTo":I
    :goto_a
    move/from16 v4, p3

    const/4 v1, 0x0

    goto :goto_b

    .line 1839
    .end local v22    # "element$iv":Ljava/lang/Object;
    .end local v25    # "bank":I
    .end local v27    # "$i$a$-forEach-MinishCapActorSpriteReader$renderDormantCompositeNpcs$renderKeys$1$2":I
    .end local v28    # "$i$f$forEach":I
    .end local v29    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v30    # "$i$f$mapNotNullTo":I
    .local v1, "$i$f$forEach":I
    .restart local v3    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$f$mapNotNullTo":I
    :cond_e
    move/from16 v28, v1

    move-object/from16 v29, v3

    move/from16 v30, v4

    .line 436
    .end local v1    # "$i$f$forEach":I
    .end local v3    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNullTo":I
    .end local v24    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v29    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v30    # "$i$f$mapNotNullTo":I
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    move/from16 v4, p3

    invoke-direct {v1, v14, v4, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;ZI)V

    invoke-static {v14, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 1823
    .end local v0    # "paletteHash":I
    .end local v13    # "source":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;
    .end local v14    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v20    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderDormantCompositeNpcs$renderKeys$1":I
    :goto_b
    if-eqz v1, :cond_f

    move-object v0, v1

    .line 1840
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 1823
    .local v1, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1824
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v1    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v15    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_f
    move-object/from16 v0, v26

    move-object/from16 v3, v29

    move/from16 v4, v30

    move/from16 v1, v36

    .end local v10    # "element$iv$iv$iv":Ljava/lang/Object;
    goto/16 :goto_6

    .line 1841
    .end local v26    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v29    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v30    # "$i$f$mapNotNullTo":I
    .end local v36    # "$i$f$mapNotNull":I
    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v1, "$i$f$mapNotNull":I
    .restart local v3    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$f$mapNotNullTo":I
    :cond_10
    move-object/from16 v26, v0

    move/from16 v36, v1

    move-object/from16 v29, v3

    move/from16 v30, v4

    move/from16 v4, p3

    .line 1842
    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$mapNotNull":I
    .end local v3    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNullTo":I
    .end local v5    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach":I
    .restart local v26    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v29    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v30    # "$i$f$mapNotNullTo":I
    .restart local v36    # "$i$f$mapNotNull":I
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v29    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v30    # "$i$f$mapNotNullTo":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 1815
    nop

    .end local v26    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v36    # "$i$f$mapNotNull":I
    check-cast v0, Ljava/lang/Iterable;

    .line 437
    invoke-static {v0}, Lkotlin/collections/MapsKt;->toMap(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v0

    .line 427
    move-object v9, v0

    .line 438
    .local v9, "renderKeys":Ljava/util/Map;
    nop

    .local v0, "$this$filterValues$iv":Ljava/util/Map;
    const/4 v1, 0x0

    .line 1843
    .local v1, "$i$f$filterValues":I
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1844
    .local v2, "result$iv":Ljava/util/LinkedHashMap;
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_11
    :goto_c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 1845
    .local v5, "entry$iv":Ljava/util/Map$Entry;
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    .local v6, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    const/4 v10, 0x0

    .line 438
    .local v10, "$i$a$-filterValues-MinishCapActorSpriteReader$renderDormantCompositeNpcs$missing$1":I
    iget-object v13, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticCompositeNpcSprites:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;

    check-cast v13, Ljava/util/Map;

    invoke-interface {v13, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    .line 1845
    .end local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .end local v10    # "$i$a$-filterValues-MinishCapActorSpriteReader$renderDormantCompositeNpcs$missing$1":I
    if-nez v13, :cond_11

    .line 1846
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v2, v6, v10}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c

    .line 1849
    .end local v5    # "entry$iv":Ljava/util/Map$Entry;
    :cond_12
    move-object v0, v2

    check-cast v0, Ljava/util/Map;

    .line 438
    .end local v0    # "$this$filterValues$iv":Ljava/util/Map;
    .end local v1    # "$i$f$filterValues":I
    .end local v2    # "result$iv":Ljava/util/LinkedHashMap;
    move-object v10, v0

    .line 439
    .local v10, "missing":Ljava/util/Map;
    invoke-interface {v10}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2d

    .line 440
    invoke-interface {v10}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$flatMap$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1850
    .local v1, "$i$f$flatMap":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1851
    .local v5, "$i$f$flatMapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_d
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_17

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 1852
    .local v13, "element$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .restart local v14    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    const/4 v15, 0x0

    .line 441
    .local v15, "$i$a$-flatMap-MinishCapActorSpriteReader$renderDormantCompositeNpcs$requests$1":I
    move-object/from16 v16, v0

    .end local v0    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .local v16, "$this$flatMap$iv":Ljava/lang/Iterable;
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticCompositeNpcSources:Ljava/util/Map;

    invoke-static {v0, v14}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;

    .line 442
    .local v0, "source":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v20

    move-object/from16 v22, v20

    .local v22, "$this$renderDormantCompositeNpcs_u24lambda_u2446_u24lambda_u2445":Ljava/util/List;
    const/16 v23, 0x0

    .line 443
    .local v23, "$i$a$-buildList-MinishCapActorSpriteReader$renderDormantCompositeNpcs$requests$1$1":I
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;->getParts()Ljava/util/List;

    move-result-object v24

    check-cast v24, Ljava/lang/Iterable;

    .restart local v24    # "$this$forEach$iv":Ljava/lang/Iterable;
    const/16 v25, 0x0

    .line 1853
    .local v25, "$i$f$forEach":I
    invoke-interface/range {v24 .. v24}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v26

    :goto_e
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v27

    if-eqz v27, :cond_13

    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v27

    .local v27, "element$iv":Ljava/lang/Object;
    move-object/from16 v28, v27

    check-cast v28, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;

    .local v28, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;
    const/16 v29, 0x0

    .line 443
    .local v29, "$i$a$-forEach-MinishCapActorSpriteReader$renderDormantCompositeNpcs$requests$1$1$1":I
    invoke-virtual/range {v28 .. v28}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;->getGraphicsAddress()J

    move-result-wide v30

    move/from16 v32, v1

    .end local v1    # "$i$f$flatMap":I
    .local v32, "$i$f$flatMap":I
    invoke-static/range {v30 .. v31}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual/range {v28 .. v28}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;->getGraphicsSize()I

    move-result v30

    move-object/from16 v31, v3

    .end local v3    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .local v31, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    move-object/from16 v3, v22

    .end local v22    # "$this$renderDormantCompositeNpcs_u24lambda_u2446_u24lambda_u2445":Ljava/util/List;
    .local v3, "$this$renderDormantCompositeNpcs_u24lambda_u2446_u24lambda_u2445":Ljava/util/List;
    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1853
    .end local v28    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;
    .end local v29    # "$i$a$-forEach-MinishCapActorSpriteReader$renderDormantCompositeNpcs$requests$1$1$1":I
    move-object/from16 v3, v31

    move/from16 v1, v32

    .end local v27    # "element$iv":Ljava/lang/Object;
    goto :goto_e

    .line 1854
    .end local v31    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v32    # "$i$f$flatMap":I
    .restart local v1    # "$i$f$flatMap":I
    .local v3, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v22    # "$this$renderDormantCompositeNpcs_u24lambda_u2446_u24lambda_u2445":Ljava/util/List;
    :cond_13
    move/from16 v32, v1

    move-object/from16 v31, v3

    move-object/from16 v3, v22

    .line 444
    .end local v1    # "$i$f$flatMap":I
    .end local v22    # "$this$renderDormantCompositeNpcs_u24lambda_u2446_u24lambda_u2445":Ljava/util/List;
    .end local v24    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v25    # "$i$f$forEach":I
    .local v3, "$this$renderDormantCompositeNpcs_u24lambda_u2446_u24lambda_u2445":Ljava/util/List;
    .restart local v31    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v32    # "$i$f$flatMap":I
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;->getParts()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/16 v22, 0x0

    .line 1855
    .local v22, "$i$f$mapNotNull":I
    new-instance v24, Ljava/util/ArrayList;

    invoke-direct/range {v24 .. v24}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v25, v0

    .end local v0    # "source":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;
    .local v25, "source":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;
    move-object/from16 v0, v24

    check-cast v0, Ljava/util/Collection;

    .local v0, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v24, v1

    .local v24, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/16 v26, 0x0

    .line 1863
    .local v26, "$i$f$mapNotNullTo":I
    move-object/from16 v27, v24

    .local v27, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v28, 0x0

    .line 1864
    .local v28, "$i$f$forEach":I
    invoke-interface/range {v27 .. v27}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v29

    :goto_f
    invoke-interface/range {v29 .. v29}, Ljava/util/Iterator;->hasNext()Z

    move-result v30

    if-eqz v30, :cond_15

    invoke-interface/range {v29 .. v29}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v30

    .local v30, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v33, v30

    .local v33, "element$iv$iv":Ljava/lang/Object;
    const/16 v34, 0x0

    .line 1863
    .local v34, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v35, v33

    check-cast v35, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;

    .local v35, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;
    const/16 v36, 0x0

    .line 444
    .local v36, "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderDormantCompositeNpcs$requests$1$1$2":I
    invoke-virtual/range {v35 .. v35}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;->getPaletteAddress()Ljava/lang/Long;

    move-result-object v35

    .line 1863
    .end local v35    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;
    .end local v36    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderDormantCompositeNpcs$requests$1$1$2":I
    if-eqz v35, :cond_14

    move-object/from16 v36, v35

    .line 1865
    .local v36, "it$iv$iv":Ljava/lang/Object;
    const/16 v35, 0x0

    .line 1863
    .local v35, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    move-object/from16 v37, v1

    move-object/from16 v1, v36

    .end local v36    # "it$iv$iv":Ljava/lang/Object;
    .local v1, "it$iv$iv":Ljava/lang/Object;
    .local v37, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .end local v1    # "it$iv$iv":Ljava/lang/Object;
    .end local v35    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    goto :goto_10

    .end local v37    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v1, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_14
    move-object/from16 v37, v1

    .line 1864
    .end local v1    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v33    # "element$iv$iv":Ljava/lang/Object;
    .end local v34    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .restart local v37    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :goto_10
    move-object/from16 v1, v37

    .end local v30    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_f

    .line 1866
    .end local v37    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v1    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_15
    move-object/from16 v37, v1

    .line 1867
    .end local v1    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v27    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v28    # "$i$f$forEach":I
    .restart local v37    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .end local v0    # "destination$iv$iv":Ljava/util/Collection;
    .end local v24    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v26    # "$i$f$mapNotNullTo":I
    check-cast v0, Ljava/util/List;

    .line 1855
    nop

    .end local v22    # "$i$f$mapNotNull":I
    .end local v37    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    check-cast v0, Ljava/lang/Iterable;

    .line 444
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1868
    .local v1, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v22

    :goto_11
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v24

    if-eqz v24, :cond_16

    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v24

    .local v24, "element$iv":Ljava/lang/Object;
    move-object/from16 v26, v24

    check-cast v26, Ljava/lang/Number;

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Number;->longValue()J

    move-result-wide v26

    .local v26, "it":J
    const/16 v28, 0x0

    .line 444
    .local v28, "$i$a$-forEach-MinishCapActorSpriteReader$renderDormantCompositeNpcs$requests$1$1$3":I
    move-object/from16 v29, v0

    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v29, "$this$forEach$iv":Ljava/lang/Iterable;
    invoke-static/range {v26 .. v27}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    move/from16 v30, v1

    const/16 v21, 0x20

    .end local v1    # "$i$f$forEach":I
    .local v30, "$i$f$forEach":I
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1868
    .end local v26    # "it":J
    .end local v28    # "$i$a$-forEach-MinishCapActorSpriteReader$renderDormantCompositeNpcs$requests$1$1$3":I
    move-object/from16 v0, v29

    move/from16 v1, v30

    .end local v24    # "element$iv":Ljava/lang/Object;
    goto :goto_11

    .line 1869
    .end local v29    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v30    # "$i$f$forEach":I
    .restart local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v1    # "$i$f$forEach":I
    :cond_16
    move-object/from16 v29, v0

    move/from16 v30, v1

    .line 445
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    nop

    .line 442
    .end local v3    # "$this$renderDormantCompositeNpcs_u24lambda_u2446_u24lambda_u2445":Ljava/util/List;
    .end local v23    # "$i$a$-buildList-MinishCapActorSpriteReader$renderDormantCompositeNpcs$requests$1$1":I
    invoke-static/range {v20 .. v20}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 445
    nop

    .line 1852
    .end local v14    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v15    # "$i$a$-flatMap-MinishCapActorSpriteReader$renderDormantCompositeNpcs$requests$1":I
    .end local v25    # "source":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;
    nop

    .line 1870
    .local v0, "list$iv$iv":Ljava/lang/Iterable;
    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    move-object/from16 v0, v16

    move-object/from16 v3, v31

    move/from16 v1, v32

    goto/16 :goto_d

    .line 1872
    .end local v13    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v31    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v32    # "$i$f$flatMap":I
    .local v0, "$this$flatMap$iv":Ljava/lang/Iterable;
    .local v1, "$i$f$flatMap":I
    .local v3, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    :cond_17
    move-object/from16 v16, v0

    move/from16 v32, v1

    move-object/from16 v31, v3

    .end local v0    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$flatMap":I
    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$flatMapTo":I
    .restart local v16    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .restart local v32    # "$i$f$flatMap":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 1850
    nop

    .end local v16    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v32    # "$i$f$flatMap":I
    check-cast v0, Ljava/lang/Iterable;

    .line 446
    nop

    .local v0, "$this$distinctBy$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1873
    .local v1, "$i$f$distinctBy":I
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 1874
    .local v2, "set$iv":Ljava/util/HashSet;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1875
    .local v3, "list$iv":Ljava/util/ArrayList;
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_18
    :goto_12
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_19

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 1876
    .local v6, "e$iv":Ljava/lang/Object;
    move-object v13, v6

    check-cast v13, Lkotlin/Pair;

    .local v13, "it":Lkotlin/Pair;
    const/4 v14, 0x0

    .line 446
    .local v14, "$i$a$-distinctBy-MinishCapActorSpriteReader$renderDormantCompositeNpcs$requests$2":I
    invoke-virtual {v13}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->longValue()J

    move-result-wide v13

    .end local v13    # "it":Lkotlin/Pair;
    .end local v14    # "$i$a$-distinctBy-MinishCapActorSpriteReader$renderDormantCompositeNpcs$requests$2":I
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    .line 1876
    nop

    .line 1877
    .local v13, "key$iv":Ljava/lang/Object;
    invoke-virtual {v2, v13}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_18

    .line 1878
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 1880
    .end local v6    # "e$iv":Ljava/lang/Object;
    .end local v13    # "key$iv":Ljava/lang/Object;
    :cond_19
    move-object/from16 v23, v3

    check-cast v23, Ljava/util/List;

    .line 446
    .end local v0    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$distinctBy":I
    .end local v2    # "set$iv":Ljava/util/HashSet;
    .end local v3    # "list$iv":Ljava/util/ArrayList;
    nop

    .line 440
    nop

    .line 447
    .local v23, "requests":Ljava/util/List;
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v26, 0x2

    const/16 v27, 0x0

    const-wide/16 v24, 0x0

    move-object/from16 v22, v0

    invoke-static/range {v22 .. v27}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v13

    .line 448
    .local v13, "replies":Ljava/util/Map;
    move-object v14, v10

    .local v14, "$this$forEach$iv":Ljava/util/Map;
    const/4 v15, 0x0

    .line 1881
    .local v15, "$i$f$forEach":I
    invoke-interface {v14}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_13
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2c

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v20, v0

    check-cast v20, Ljava/util/Map$Entry;

    .local v20, "element$iv":Ljava/util/Map$Entry;
    const/16 v22, 0x0

    .line 448
    .local v22, "$i$a$-forEach-MinishCapActorSpriteReader$renderDormantCompositeNpcs$2":I
    invoke-interface/range {v20 .. v20}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v6, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    invoke-interface/range {v20 .. v20}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    .line 449
    .local v5, "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticCompositeNpcSources:Ljava/util/Map;

    invoke-static {v0, v6}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v24, v0

    check-cast v24, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;

    .line 450
    .local v24, "source":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;
    invoke-virtual/range {v24 .. v24}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;->getParts()Ljava/util/List;

    move-result-object v0

    move-object/from16 v25, v0

    check-cast v25, Ljava/lang/Iterable;

    .local v25, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/16 v26, 0x0

    .line 1882
    .local v26, "$i$f$mapNotNull":I
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .local v0, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v27, v25

    .local v27, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/16 v28, 0x0

    .line 1890
    .local v28, "$i$f$mapNotNullTo":I
    move-object/from16 v29, v27

    .local v29, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v30, 0x0

    .line 1891
    .restart local v30    # "$i$f$forEach":I
    invoke-interface/range {v29 .. v29}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v31

    :goto_14
    invoke-interface/range {v31 .. v31}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface/range {v31 .. v31}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v32

    .local v32, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v33, v32

    .restart local v33    # "element$iv$iv":Ljava/lang/Object;
    const/16 v34, 0x0

    .line 1890
    .restart local v34    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v35, v33

    check-cast v35, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;

    .local v35, "part":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;
    const/16 v36, 0x0

    .line 451
    .local v36, "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderDormantCompositeNpcs$2$placements$1":I
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->frameLayouts:Ljava/util/Map;

    invoke-virtual/range {v35 .. v35}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;->getFrameKey()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;

    if-nez v1, :cond_1a

    move-object v8, v0

    move-object/from16 v21, v6

    move-object/from16 v38, v10

    const/4 v4, 0x0

    move-object v10, v5

    goto/16 :goto_1e

    .line 452
    .local v1, "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    :cond_1a
    invoke-virtual/range {v35 .. v35}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;->getGraphicsAddress()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v13, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 453
    if-eqz v2, :cond_27

    .line 452
    nop

    .line 453
    move-object v3, v2

    .line 1694
    .local v3, "it":[B
    const/16 v37, 0x0

    .line 453
    .local v37, "$i$a$-takeIf-MinishCapActorSpriteReader$renderDormantCompositeNpcs$2$placements$1$graphics$1":I
    move-object/from16 v38, v0

    .end local v0    # "destination$iv$iv":Ljava/util/Collection;
    .local v38, "destination$iv$iv":Ljava/util/Collection;
    array-length v0, v3

    move-object/from16 v39, v2

    invoke-virtual/range {v35 .. v35}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;->getGraphicsSize()I

    move-result v2

    if-ne v0, v2, :cond_1b

    const/4 v0, 0x1

    goto :goto_15

    :cond_1b
    const/4 v0, 0x0

    .end local v3    # "it":[B
    .end local v37    # "$i$a$-takeIf-MinishCapActorSpriteReader$renderDormantCompositeNpcs$2$placements$1$graphics$1":I
    :goto_15
    if-eqz v0, :cond_1c

    move-object/from16 v2, v39

    goto :goto_16

    :cond_1c
    const/4 v2, 0x0

    .line 452
    :goto_16
    if-eqz v2, :cond_26

    .line 455
    .local v2, "graphics":[B
    nop

    .line 456
    invoke-virtual/range {v35 .. v35}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;->getPaletteAddress()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_1d

    invoke-virtual/range {v35 .. v35}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;->getPaletteAddress()Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v13, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    goto :goto_17

    .line 457
    :cond_1d
    invoke-virtual/range {v35 .. v35}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;->getLivePaletteBank()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1e

    .line 458
    invoke-virtual/range {v35 .. v35}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;->getLivePaletteBank()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v3, 0x20

    mul-int/2addr v0, v3

    .line 459
    .local v0, "start":I
    add-int/lit8 v3, v0, 0x20

    invoke-static {v8, v0, v3}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v0

    .end local v0    # "start":I
    goto :goto_17

    .line 461
    :cond_1e
    const/4 v0, 0x0

    .line 455
    :goto_17
    nop

    .line 462
    if-eqz v0, :cond_25

    .line 455
    nop

    .line 462
    move-object v3, v0

    .line 1694
    .restart local v3    # "it":[B
    const/16 v37, 0x0

    .line 462
    .local v37, "$i$a$-takeIf-MinishCapActorSpriteReader$renderDormantCompositeNpcs$2$placements$1$palette$1":I
    move-object/from16 v39, v0

    array-length v0, v3

    const/16 v8, 0x20

    if-lt v0, v8, :cond_1f

    const/4 v0, 0x1

    goto :goto_18

    :cond_1f
    const/4 v0, 0x0

    .end local v3    # "it":[B
    .end local v37    # "$i$a$-takeIf-MinishCapActorSpriteReader$renderDormantCompositeNpcs$2$placements$1$palette$1":I
    :goto_18
    if-eqz v0, :cond_20

    move-object/from16 v3, v39

    goto :goto_19

    :cond_20
    const/4 v3, 0x0

    .line 455
    :goto_19
    if-eqz v3, :cond_24

    .line 463
    .local v3, "palette":[B
    nop

    .line 464
    nop

    .line 465
    nop

    .line 466
    nop

    .line 467
    nop

    .line 468
    invoke-virtual/range {v24 .. v24}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;->getFlipX()Z

    move-result v21

    .line 469
    invoke-virtual/range {v24 .. v24}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;->getFlipY()Z

    move-result v37

    .line 463
    move-object/from16 v8, v38

    .end local v38    # "destination$iv$iv":Ljava/util/Collection;
    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v0, p0

    move/from16 v4, p3

    move-object/from16 v38, v10

    move-object v10, v5

    .end local v5    # "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .local v10, "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .local v38, "missing":Ljava/util/Map;
    move/from16 v5, v21

    move-object/from16 v21, v6

    .end local v6    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v21, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    move/from16 v6, v37

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->renderStaticNpc(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;[B[BZZZ)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-result-object v0

    if-nez v0, :cond_21

    .line 471
    const/4 v4, 0x0

    goto/16 :goto_1e

    .line 472
    .local v0, "rendered":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    :cond_21
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;

    .line 473
    invoke-virtual/range {v24 .. v24}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;->getFlipX()Z

    move-result v5

    if-eqz v5, :cond_22

    invoke-virtual/range {v35 .. v35}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;->getDx()I

    move-result v5

    neg-int v5, v5

    goto :goto_1a

    :cond_22
    invoke-virtual/range {v35 .. v35}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;->getDx()I

    move-result v5

    :goto_1a
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;->getOffsetX()I

    move-result v6

    add-int/2addr v5, v6

    .line 474
    invoke-virtual/range {v24 .. v24}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;->getFlipY()Z

    move-result v6

    if-eqz v6, :cond_23

    invoke-virtual/range {v35 .. v35}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;->getDy()I

    move-result v6

    neg-int v6, v6

    goto :goto_1b

    :cond_23
    invoke-virtual/range {v35 .. v35}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;->getDy()I

    move-result v6

    :goto_1b
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;->getOffsetY()I

    move-result v37

    add-int v6, v6, v37

    .line 475
    move-object/from16 v37, v1

    .end local v1    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .local v37, "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 472
    invoke-direct {v4, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;-><init>(IILandroid/graphics/Bitmap;)V

    .line 476
    goto :goto_1e

    .line 455
    .end local v0    # "rendered":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .end local v3    # "palette":[B
    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v21    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v37    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .restart local v1    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .restart local v5    # "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .restart local v6    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v10, "missing":Ljava/util/Map;
    .local v38, "destination$iv$iv":Ljava/util/Collection;
    :cond_24
    move-object/from16 v37, v1

    move-object/from16 v21, v6

    move-object/from16 v8, v38

    move-object/from16 v38, v10

    move-object v10, v5

    .end local v1    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .end local v5    # "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .end local v6    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v8    # "destination$iv$iv":Ljava/util/Collection;
    .local v10, "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .restart local v21    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v37    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .local v38, "missing":Ljava/util/Map;
    goto :goto_1c

    .line 462
    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v21    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v37    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .restart local v1    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .restart local v5    # "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .restart local v6    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v10, "missing":Ljava/util/Map;
    .local v38, "destination$iv$iv":Ljava/util/Collection;
    :cond_25
    move-object/from16 v37, v1

    move-object/from16 v21, v6

    move-object/from16 v8, v38

    move-object/from16 v38, v10

    move-object v10, v5

    .end local v1    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .end local v5    # "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .end local v6    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v8    # "destination$iv$iv":Ljava/util/Collection;
    .local v10, "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .restart local v21    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v37    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .local v38, "missing":Ljava/util/Map;
    :goto_1c
    const/4 v4, 0x0

    goto :goto_1e

    .line 452
    .end local v2    # "graphics":[B
    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v21    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v37    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .restart local v1    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .restart local v5    # "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .restart local v6    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v10, "missing":Ljava/util/Map;
    .local v38, "destination$iv$iv":Ljava/util/Collection;
    :cond_26
    move-object/from16 v37, v1

    move-object/from16 v21, v6

    move-object/from16 v8, v38

    move-object/from16 v38, v10

    move-object v10, v5

    .end local v1    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .end local v5    # "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .end local v6    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v8    # "destination$iv$iv":Ljava/util/Collection;
    .local v10, "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .restart local v21    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v37    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .local v38, "missing":Ljava/util/Map;
    goto :goto_1d

    .line 453
    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v21    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v37    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .end local v38    # "missing":Ljava/util/Map;
    .local v0, "destination$iv$iv":Ljava/util/Collection;
    .restart local v1    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .restart local v5    # "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .restart local v6    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v10, "missing":Ljava/util/Map;
    :cond_27
    move-object v8, v0

    move-object/from16 v37, v1

    move-object/from16 v21, v6

    move-object/from16 v38, v10

    move-object v10, v5

    .line 454
    .end local v0    # "destination$iv$iv":Ljava/util/Collection;
    .end local v1    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .end local v5    # "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .end local v6    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v8    # "destination$iv$iv":Ljava/util/Collection;
    .local v10, "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .restart local v21    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v37    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .restart local v38    # "missing":Ljava/util/Map;
    :goto_1d
    const/4 v4, 0x0

    .line 1890
    .end local v35    # "part":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;
    .end local v36    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderDormantCompositeNpcs$2$placements$1":I
    .end local v37    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    :goto_1e
    if-eqz v4, :cond_28

    move-object v0, v4

    .line 1892
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 1890
    .local v1, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v8, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1891
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v1    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v33    # "element$iv$iv":Ljava/lang/Object;
    .end local v34    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_28
    move/from16 v4, p3

    move-object v0, v8

    move-object v5, v10

    move-object/from16 v6, v21

    move-object/from16 v10, v38

    move-object/from16 v8, p2

    .end local v32    # "element$iv$iv$iv":Ljava/lang/Object;
    goto/16 :goto_14

    .line 1893
    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v21    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v38    # "missing":Ljava/util/Map;
    .local v0, "destination$iv$iv":Ljava/util/Collection;
    .restart local v5    # "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .restart local v6    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v10, "missing":Ljava/util/Map;
    :cond_29
    move-object v8, v0

    move-object/from16 v21, v6

    move-object/from16 v38, v10

    move-object v10, v5

    .line 1894
    .end local v0    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .end local v6    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v29    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v30    # "$i$f$forEach":I
    .restart local v8    # "destination$iv$iv":Ljava/util/Collection;
    .local v10, "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .restart local v21    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v38    # "missing":Ljava/util/Map;
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v27    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v28    # "$i$f$mapNotNullTo":I
    move-object v0, v8

    check-cast v0, Ljava/util/List;

    .line 1882
    nop

    .line 450
    .end local v25    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v26    # "$i$f$mapNotNull":I
    nop

    .line 478
    .local v0, "placements":Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual/range {v24 .. v24}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;->getParts()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-eq v1, v2, :cond_2a

    .line 482
    goto :goto_1f

    .line 484
    :cond_2a
    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->composite(Ljava/util/List;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-result-object v25

    if-eqz v25, :cond_2b

    const/16 v30, 0x7

    const/16 v31, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x1

    invoke-static/range {v25 .. v31}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;->copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;Landroid/graphics/Bitmap;IIZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-result-object v1

    if-eqz v1, :cond_2b

    .local v1, "rendered":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    const/4 v2, 0x0

    .line 485
    .local v2, "$i$a$-let-MinishCapActorSpriteReader$renderDormantCompositeNpcs$2$1":I
    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticCompositeNpcSprites:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;

    check-cast v3, Ljava/util/Map;

    invoke-interface {v3, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 486
    nop

    .end local v1    # "rendered":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .end local v2    # "$i$a$-let-MinishCapActorSpriteReader$renderDormantCompositeNpcs$2$1":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 484
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 487
    .end local v0    # "placements":Ljava/util/List;
    .end local v24    # "source":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;
    :cond_2b
    nop

    .line 1881
    .end local v10    # "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .end local v21    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v22    # "$i$a$-forEach-MinishCapActorSpriteReader$renderDormantCompositeNpcs$2":I
    :goto_1f
    move-object/from16 v8, p2

    move/from16 v4, p3

    move-object/from16 v10, v38

    .end local v20    # "element$iv":Ljava/util/Map$Entry;
    goto/16 :goto_13

    .line 1895
    .end local v38    # "missing":Ljava/util/Map;
    .local v10, "missing":Ljava/util/Map;
    :cond_2c
    move-object/from16 v38, v10

    .end local v10    # "missing":Ljava/util/Map;
    .restart local v38    # "missing":Ljava/util/Map;
    goto :goto_20

    .line 439
    .end local v13    # "replies":Ljava/util/Map;
    .end local v14    # "$this$forEach$iv":Ljava/util/Map;
    .end local v15    # "$i$f$forEach":I
    .end local v23    # "requests":Ljava/util/List;
    .end local v38    # "missing":Ljava/util/Map;
    .restart local v10    # "missing":Ljava/util/Map;
    :cond_2d
    move-object/from16 v38, v10

    .line 490
    .end local v10    # "missing":Ljava/util/Map;
    .restart local v38    # "missing":Ljava/util/Map;
    :goto_20
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object v0

    move-object v1, v0

    .local v1, "$this$renderDormantCompositeNpcs_u24lambda_u2455":Ljava/util/Map;
    const/4 v2, 0x0

    .line 491
    .local v2, "$i$a$-buildMap-MinishCapActorSpriteReader$renderDormantCompositeNpcs$3":I
    move-object v3, v11

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1896
    .local v4, "$i$f$forEach":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_21
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_30

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v8, v6

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v8, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/4 v10, 0x0

    .line 492
    .local v10, "$i$a$-forEach-MinishCapActorSpriteReader$renderDormantCompositeNpcs$3$1":I
    invoke-direct {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->dormantNpcKey(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    move-result-object v13

    .line 493
    .local v13, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    invoke-interface {v9, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    if-nez v14, :cond_2e

    move/from16 v19, v2

    goto :goto_23

    .line 494
    .local v14, "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    :cond_2e
    iget-object v15, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticCompositeNpcSprites:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;

    invoke-virtual {v15, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    if-eqz v15, :cond_2f

    .line 1694
    .local v15, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    const/16 v16, 0x0

    .line 494
    .local v16, "$i$a$-let-MinishCapActorSpriteReader$renderDormantCompositeNpcs$3$1$1":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v17

    move/from16 v19, v2

    .end local v2    # "$i$a$-buildMap-MinishCapActorSpriteReader$renderDormantCompositeNpcs$3":I
    .local v19, "$i$a$-buildMap-MinishCapActorSpriteReader$renderDormantCompositeNpcs$3":I
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .end local v15    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .end local v16    # "$i$a$-let-MinishCapActorSpriteReader$renderDormantCompositeNpcs$3$1$1":I
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_22

    .end local v19    # "$i$a$-buildMap-MinishCapActorSpriteReader$renderDormantCompositeNpcs$3":I
    .restart local v2    # "$i$a$-buildMap-MinishCapActorSpriteReader$renderDormantCompositeNpcs$3":I
    :cond_2f
    move/from16 v19, v2

    .line 495
    .end local v2    # "$i$a$-buildMap-MinishCapActorSpriteReader$renderDormantCompositeNpcs$3":I
    .restart local v19    # "$i$a$-buildMap-MinishCapActorSpriteReader$renderDormantCompositeNpcs$3":I
    :goto_22
    nop

    .line 1896
    .end local v8    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v10    # "$i$a$-forEach-MinishCapActorSpriteReader$renderDormantCompositeNpcs$3$1":I
    .end local v13    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v14    # "renderKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    :goto_23
    move/from16 v2, v19

    .end local v6    # "element$iv":Ljava/lang/Object;
    goto :goto_21

    .line 1897
    .end local v19    # "$i$a$-buildMap-MinishCapActorSpriteReader$renderDormantCompositeNpcs$3":I
    .restart local v2    # "$i$a$-buildMap-MinishCapActorSpriteReader$renderDormantCompositeNpcs$3":I
    :cond_30
    nop

    .line 496
    .end local v3    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$forEach":I
    nop

    .line 490
    .end local v1    # "$this$renderDormantCompositeNpcs_u24lambda_u2455":Ljava/util/Map;
    .end local v2    # "$i$a$-buildMap-MinishCapActorSpriteReader$renderDormantCompositeNpcs$3":I
    invoke-static {v0}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method private final renderDormantNpcs(Ljava/util/List;[BZ)Ljava/util/Map;
    .locals 28
    .param p1, "actors"    # Ljava/util/List;
    .param p2, "palettes"    # [B
    .param p3, "oneDimensional"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;[BZ)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;"
        }
    .end annotation

    .line 362
    move-object/from16 v9, p0

    move/from16 v10, p3

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1757
    .local v1, "$i$f$filter":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1758
    .local v4, "$i$f$filterTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v6

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v11, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/4 v12, 0x0

    .line 363
    .local v12, "$i$a$-filter-MinishCapActorSpriteReader$renderDormantNpcs$candidates$1":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getKind()I

    move-result v13

    const/4 v14, 0x7

    if-ne v13, v14, :cond_1

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getGraphicsInitialized()Z

    move-result v13

    if-nez v13, :cond_1

    .line 364
    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM_STATIC_SINGLE_PART_NPCS:Ljava/util/Set;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getId()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v13, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    const/4 v7, 0x1

    goto :goto_1

    :cond_1
    const/4 v7, 0x0

    .line 1758
    .end local v11    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v12    # "$i$a$-filter-MinishCapActorSpriteReader$renderDormantNpcs$candidates$1":I
    :goto_1
    if-eqz v7, :cond_0

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1759
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterTo":I
    check-cast v2, Ljava/util/List;

    .line 1757
    nop

    .line 362
    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter":I
    move-object v11, v2

    .line 366
    .local v11, "candidates":Ljava/util/List;
    move-object v0, v11

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1760
    .local v1, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1761
    .local v4, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 1762
    .local v6, "item$iv$iv":Ljava/lang/Object;
    move-object v12, v6

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/4 v13, 0x0

    .line 366
    .local v13, "$i$a$-map-MinishCapActorSpriteReader$renderDormantNpcs$keys$1":I
    invoke-direct {v9, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->dormantNpcKey(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    move-result-object v12

    .line 1762
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v13    # "$i$a$-map-MinishCapActorSpriteReader$renderDormantNpcs$keys$1":I
    invoke-interface {v2, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1763
    .end local v6    # "item$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapTo":I
    check-cast v2, Ljava/util/List;

    .line 1760
    nop

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$map":I
    check-cast v2, Ljava/lang/Iterable;

    .line 366
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v12

    .line 367
    .local v12, "keys":Ljava/util/List;
    invoke-direct {v9, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->resolveStaticNpcSources(Ljava/util/List;)V

    .line 368
    move-object v0, v12

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1764
    .local v1, "$i$f$mapNotNull":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1772
    .local v4, "$i$f$mapNotNullTo":I
    move-object v5, v3

    .local v5, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1773
    .local v6, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_6

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v15, v14

    .local v15, "element$iv$iv":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 1772
    .local v16, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object v7, v15

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v7, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    const/16 v18, 0x0

    .line 368
    .local v18, "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderDormantNpcs$1":I
    iget-object v8, v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticNpcSources:Ljava/util/Map;

    invoke-interface {v8, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;

    if-eqz v8, :cond_4

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->getFrameKey()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    move-result-object v8

    goto :goto_4

    :cond_4
    const/4 v8, 0x0

    .line 1772
    .end local v7    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v18    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderDormantNpcs$1":I
    :goto_4
    if-eqz v8, :cond_5

    move-object v7, v8

    .line 1774
    .local v7, "it$iv$iv":Ljava/lang/Object;
    const/4 v8, 0x0

    .line 1772
    .local v8, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v2, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1773
    .end local v7    # "it$iv$iv":Ljava/lang/Object;
    .end local v8    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v15    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_5
    nop

    .end local v14    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_3

    .line 1775
    :cond_6
    nop

    .line 1776
    .end local v5    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach":I
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNullTo":I
    check-cast v2, Ljava/util/List;

    .line 1764
    nop

    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$mapNotNull":I
    check-cast v2, Ljava/lang/Iterable;

    .line 368
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    invoke-direct {v9, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->preloadFrameLayouts(Ljava/util/Set;)V

    .line 370
    move-object v0, v12

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1777
    .local v1, "$i$f$filter":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1778
    .local v4, "$i$f$filterTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_7
    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v7, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    const/4 v8, 0x0

    .line 371
    .local v8, "$i$a$-filter-MinishCapActorSpriteReader$renderDormantNpcs$missing$1":I
    iget-object v13, v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticNpcSources:Ljava/util/Map;

    invoke-interface {v13, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_8

    iget-object v13, v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticNpcSprites:Ljava/util/Map;

    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcRenderKey;

    invoke-direct {v14, v7, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcRenderKey;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;Z)V

    invoke-interface {v13, v14}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_8

    const/4 v7, 0x1

    goto :goto_6

    :cond_8
    const/4 v7, 0x0

    .line 1778
    .end local v7    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v8    # "$i$a$-filter-MinishCapActorSpriteReader$renderDormantNpcs$missing$1":I
    :goto_6
    if-eqz v7, :cond_7

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 1779
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_9
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterTo":I
    check-cast v2, Ljava/util/List;

    .line 1777
    nop

    .line 370
    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter":I
    move-object v13, v2

    .line 373
    .local v13, "missing":Ljava/util/List;
    move-object v0, v13

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    .line 374
    move-object v0, v13

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$flatMap$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1780
    .local v1, "$i$f$flatMap":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1781
    .local v4, "$i$f$flatMapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 1782
    .restart local v6    # "element$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .restart local v7    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    const/4 v8, 0x0

    .line 375
    .local v8, "$i$a$-flatMap-MinishCapActorSpriteReader$renderDormantNpcs$requests$1":I
    iget-object v15, v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticNpcSources:Ljava/util/Map;

    invoke-static {v15, v7}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;

    .line 376
    .local v15, "source":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;
    const/4 v14, 0x2

    new-array v14, v14, [Lkotlin/Pair;

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->getGraphicsAddress()J

    move-result-wide v20

    move-object/from16 v18, v0

    .end local v0    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .local v18, "$this$flatMap$iv":Ljava/lang/Iterable;
    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->getGraphicsSize()I

    move-result v20

    move/from16 v21, v1

    .end local v1    # "$i$f$flatMap":I
    .local v21, "$i$f$flatMap":I
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, v14, v1

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->getPaletteAddress()J

    move-result-wide v19

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v16, 0x20

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, v14, v1

    invoke-static {v14}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1782
    .end local v7    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v8    # "$i$a$-flatMap-MinishCapActorSpriteReader$renderDormantNpcs$requests$1":I
    .end local v15    # "source":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;
    nop

    .line 1783
    .local v0, "list$iv$iv":Ljava/lang/Iterable;
    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    move-object/from16 v0, v18

    move/from16 v1, v21

    goto :goto_7

    .line 1785
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    .end local v18    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$flatMap":I
    .local v0, "$this$flatMap$iv":Ljava/lang/Iterable;
    .restart local v1    # "$i$f$flatMap":I
    :cond_a
    move-object/from16 v18, v0

    move/from16 v21, v1

    .end local v0    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$flatMap":I
    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$flatMapTo":I
    .restart local v18    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .restart local v21    # "$i$f$flatMap":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 1780
    nop

    .end local v18    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$flatMap":I
    check-cast v0, Ljava/lang/Iterable;

    .line 377
    nop

    .local v0, "$this$distinctBy$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1786
    .local v1, "$i$f$distinctBy":I
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 1787
    .local v2, "set$iv":Ljava/util/HashSet;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1788
    .local v3, "list$iv":Ljava/util/ArrayList;
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_b
    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1789
    .local v5, "e$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Lkotlin/Pair;

    .local v6, "it":Lkotlin/Pair;
    const/4 v7, 0x0

    .line 377
    .local v7, "$i$a$-distinctBy-MinishCapActorSpriteReader$renderDormantNpcs$requests$2":I
    invoke-virtual {v6}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    .end local v6    # "it":Lkotlin/Pair;
    .end local v7    # "$i$a$-distinctBy-MinishCapActorSpriteReader$renderDormantNpcs$requests$2":I
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 1789
    nop

    .line 1790
    .local v6, "key$iv":Ljava/lang/Object;
    invoke-virtual {v2, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 1791
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 1793
    .end local v5    # "e$iv":Ljava/lang/Object;
    .end local v6    # "key$iv":Ljava/lang/Object;
    :cond_c
    move-object/from16 v18, v3

    check-cast v18, Ljava/util/List;

    .line 377
    .end local v0    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$distinctBy":I
    .end local v2    # "set$iv":Ljava/util/HashSet;
    .end local v3    # "list$iv":Ljava/util/ArrayList;
    nop

    .line 374
    nop

    .line 378
    .local v18, "requests":Ljava/util/List;
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v21, 0x2

    const/16 v22, 0x0

    const-wide/16 v19, 0x0

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v22}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v14

    .line 379
    .local v14, "replies":Ljava/util/Map;
    move-object v15, v13

    check-cast v15, Ljava/lang/Iterable;

    .local v15, "$this$forEach$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 1794
    .local v17, "$i$f$forEach":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_9
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    .local v20, "element$iv":Ljava/lang/Object;
    move-object/from16 v8, v20

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v8, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    const/16 v21, 0x0

    .line 380
    .local v21, "$i$a$-forEach-MinishCapActorSpriteReader$renderDormantNpcs$2":I
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticNpcSources:Ljava/util/Map;

    invoke-static {v0, v8}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v22, v0

    check-cast v22, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;

    .line 381
    .local v22, "source":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;
    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->getGraphicsAddress()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, [B

    .line 382
    .local v7, "graphics":[B
    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->getPaletteAddress()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, [B

    .line 383
    .local v6, "palette":[B
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->frameLayouts:Ljava/util/Map;

    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->getFrameKey()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;

    .line 384
    .local v23, "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    if-eqz v7, :cond_11

    array-length v0, v7

    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->getGraphicsSize()I

    move-result v1

    if-ne v0, v1, :cond_11

    .line 385
    if-eqz v6, :cond_10

    array-length v0, v6

    const/16 v5, 0x20

    if-lt v0, v5, :cond_f

    if-nez v23, :cond_d

    move/from16 v27, v5

    move-object/from16 v25, v6

    move-object/from16 v26, v7

    move-object/from16 v16, v12

    move-object v12, v8

    goto :goto_b

    .line 390
    :cond_d
    const/16 v16, 0x30

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v23

    move-object v2, v7

    move-object v3, v6

    move/from16 v4, p3

    move/from16 v27, v5

    move/from16 v5, v25

    move-object/from16 v25, v6

    .end local v6    # "palette":[B
    .local v25, "palette":[B
    move/from16 v6, v26

    move-object/from16 v26, v7

    .end local v7    # "graphics":[B
    .local v26, "graphics":[B
    move/from16 v7, v16

    move-object/from16 v16, v12

    move-object v12, v8

    .end local v8    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v12, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v16, "keys":Ljava/util/List;
    move-object/from16 v8, v24

    invoke-static/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->renderStaticNpc$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;[B[BZZZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-result-object v0

    if-eqz v0, :cond_e

    .local v0, "rendered":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    const/4 v1, 0x0

    .line 391
    .local v1, "$i$a$-let-MinishCapActorSpriteReader$renderDormantNpcs$2$1":I
    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticNpcSprites:Ljava/util/Map;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcRenderKey;

    invoke-direct {v3, v12, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcRenderKey;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;Z)V

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 392
    nop

    .line 390
    .end local v0    # "rendered":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .end local v1    # "$i$a$-let-MinishCapActorSpriteReader$renderDormantNpcs$2$1":I
    nop

    .line 393
    :cond_e
    goto :goto_c

    .line 385
    .end local v16    # "keys":Ljava/util/List;
    .end local v25    # "palette":[B
    .end local v26    # "graphics":[B
    .restart local v6    # "palette":[B
    .restart local v7    # "graphics":[B
    .restart local v8    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v12, "keys":Ljava/util/List;
    :cond_f
    move/from16 v27, v5

    move-object/from16 v25, v6

    move-object/from16 v26, v7

    move-object/from16 v16, v12

    goto :goto_a

    :cond_10
    move-object/from16 v25, v6

    move-object/from16 v26, v7

    move-object/from16 v16, v12

    const/16 v27, 0x20

    :goto_a
    move-object v12, v8

    .end local v6    # "palette":[B
    .end local v7    # "graphics":[B
    .end local v8    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v12, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v16    # "keys":Ljava/util/List;
    .restart local v25    # "palette":[B
    .restart local v26    # "graphics":[B
    goto :goto_b

    .line 384
    .end local v16    # "keys":Ljava/util/List;
    .end local v25    # "palette":[B
    .end local v26    # "graphics":[B
    .restart local v6    # "palette":[B
    .restart local v7    # "graphics":[B
    .restart local v8    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v12, "keys":Ljava/util/List;
    :cond_11
    move-object/from16 v25, v6

    move-object/from16 v26, v7

    move-object/from16 v16, v12

    const/16 v27, 0x20

    move-object v12, v8

    .line 386
    .end local v6    # "palette":[B
    .end local v7    # "graphics":[B
    .end local v8    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v12, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v16    # "keys":Ljava/util/List;
    .restart local v25    # "palette":[B
    .restart local v26    # "graphics":[B
    :goto_b
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticNpcs:Ljava/util/Set;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 387
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticNpcSources:Ljava/util/Map;

    invoke-interface {v0, v12}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 388
    nop

    .line 1794
    .end local v12    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v21    # "$i$a$-forEach-MinishCapActorSpriteReader$renderDormantNpcs$2":I
    .end local v22    # "source":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;
    .end local v23    # "layout":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .end local v25    # "palette":[B
    .end local v26    # "graphics":[B
    :goto_c
    move-object/from16 v12, v16

    .end local v20    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_9

    .line 1795
    .end local v16    # "keys":Ljava/util/List;
    .local v12, "keys":Ljava/util/List;
    :cond_12
    move-object/from16 v16, v12

    .end local v12    # "keys":Ljava/util/List;
    .restart local v16    # "keys":Ljava/util/List;
    goto :goto_d

    .line 373
    .end local v14    # "replies":Ljava/util/Map;
    .end local v15    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v16    # "keys":Ljava/util/List;
    .end local v17    # "$i$f$forEach":I
    .end local v18    # "requests":Ljava/util/List;
    .restart local v12    # "keys":Ljava/util/List;
    :cond_13
    move-object/from16 v16, v12

    .line 396
    .end local v12    # "keys":Ljava/util/List;
    .restart local v16    # "keys":Ljava/util/List;
    :goto_d
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object v0

    move-object v1, v0

    .local v1, "$this$renderDormantNpcs_u24lambda_u2433":Ljava/util/Map;
    const/4 v2, 0x0

    .line 397
    .local v2, "$i$a$-buildMap-MinishCapActorSpriteReader$renderDormantNpcs$rendered$1":I
    move-object v3, v11

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1796
    .local v4, "$i$f$forEach":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_15

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v7, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/4 v8, 0x0

    .line 398
    .local v8, "$i$a$-forEach-MinishCapActorSpriteReader$renderDormantNpcs$rendered$1$1":I
    iget-object v12, v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticNpcSprites:Ljava/util/Map;

    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcRenderKey;

    invoke-direct {v9, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->dormantNpcKey(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    move-result-object v15

    invoke-direct {v14, v15, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcRenderKey;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;Z)V

    invoke-interface {v12, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    if-eqz v12, :cond_14

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    const/4 v14, 0x0

    .line 399
    .local v14, "$i$a$-let-MinishCapActorSpriteReader$renderDormantNpcs$rendered$1$1$1":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-interface {v1, v15, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 400
    nop

    .line 398
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .end local v14    # "$i$a$-let-MinishCapActorSpriteReader$renderDormantNpcs$rendered$1$1$1":I
    nop

    .line 401
    :cond_14
    nop

    .line 1796
    .end local v7    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v8    # "$i$a$-forEach-MinishCapActorSpriteReader$renderDormantNpcs$rendered$1$1":I
    nop

    .end local v6    # "element$iv":Ljava/lang/Object;
    goto :goto_e

    .line 1797
    :cond_15
    nop

    .line 402
    .end local v3    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$forEach":I
    nop

    .line 396
    .end local v1    # "$this$renderDormantNpcs_u24lambda_u2433":Ljava/util/Map;
    .end local v2    # "$i$a$-buildMap-MinishCapActorSpriteReader$renderDormantNpcs$rendered$1":I
    invoke-static {v0}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 402
    invoke-static {v0}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 396
    nop

    .line 403
    .local v0, "rendered":Ljava/util/Map;
    invoke-direct/range {p0 .. p3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->renderDormantCompositeNpcs(Ljava/util/List;[BZ)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 404
    return-object v0
.end method

.method private final renderLiveActor(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Ljava/util/List;IIII[BZ[B)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .locals 22
    .param p1, "actor"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .param p2, "entries"    # Ljava/util/List;
    .param p3, "scrollX"    # I
    .param p4, "scrollY"    # I
    .param p5, "originX"    # I
    .param p6, "originY"    # I
    .param p7, "palettes"    # [B
    .param p8, "oneDimensional"    # Z
    .param p9, "vram"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;",
            ">;IIII[BZ[B)",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;"
        }
    .end annotation

    .line 1204
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 2244
    .local v2, "$i$f$mapNotNull":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 2252
    .local v5, "$i$f$mapNotNullTo":I
    move-object v6, v4

    .local v6, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 2253
    .local v7, "$i$f$forEach":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    .local v10, "element$iv$iv":Ljava/lang/Object;
    const/4 v11, 0x0

    .line 2252
    .local v11, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object v12, v10

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;

    .local v12, "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    const/4 v13, 0x0

    .line 1205
    .local v13, "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderLiveActor$placements$1":I
    move-object/from16 v14, p7

    move/from16 v15, p8

    move-object/from16 v16, v1

    move-object/from16 v1, p9

    .end local v1    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v16, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    invoke-direct {v0, v12, v14, v15, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->decodeOamCached(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;[BZ[B)Landroid/graphics/Bitmap;

    move-result-object v17

    if-nez v17, :cond_0

    .line 1206
    const/16 v17, 0x0

    move/from16 v20, v2

    move-object/from16 v21, v4

    move-object/from16 v1, v17

    move/from16 v17, v5

    goto :goto_1

    .line 1205
    :cond_0
    move-object/from16 v18, v17

    .line 1207
    .local v18, "bitmap":Landroid/graphics/Bitmap;
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;

    .line 1208
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getX()I

    move-result v17

    add-int v17, v17, p3

    sub-int v17, v17, p5

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getX()I

    move-result v19

    move/from16 v20, v2

    .end local v2    # "$i$f$mapNotNull":I
    .local v20, "$i$f$mapNotNull":I
    sub-int v2, v17, v19

    .line 1209
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getY()I

    move-result v17

    add-int v17, v17, p4

    sub-int v17, v17, p6

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getY()I

    move-result v19

    move-object/from16 v21, v4

    .end local v4    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .local v21, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    sub-int v4, v17, v19

    .line 1210
    nop

    .line 1207
    move/from16 v17, v5

    move-object/from16 v5, v18

    .end local v18    # "bitmap":Landroid/graphics/Bitmap;
    .local v5, "bitmap":Landroid/graphics/Bitmap;
    .local v17, "$i$f$mapNotNullTo":I
    invoke-direct {v1, v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;-><init>(IILandroid/graphics/Bitmap;)V

    .line 1211
    nop

    .line 2252
    .end local v5    # "bitmap":Landroid/graphics/Bitmap;
    .end local v12    # "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    .end local v13    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderLiveActor$placements$1":I
    :goto_1
    if-eqz v1, :cond_1

    .line 2254
    .local v1, "it$iv$iv":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 2252
    .local v2, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v3, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2253
    .end local v1    # "it$iv$iv":Ljava/lang/Object;
    .end local v2    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    .end local v11    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_1
    move-object/from16 v1, v16

    move/from16 v5, v17

    move/from16 v2, v20

    move-object/from16 v4, v21

    .end local v9    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_0

    .line 2255
    .end local v16    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$mapNotNullTo":I
    .end local v20    # "$i$f$mapNotNull":I
    .end local v21    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .local v1, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v2, "$i$f$mapNotNull":I
    .restart local v4    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .local v5, "$i$f$mapNotNullTo":I
    :cond_2
    move-object/from16 v16, v1

    move/from16 v20, v2

    .line 2256
    .end local v1    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$mapNotNull":I
    .end local v6    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEach":I
    .restart local v16    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v20    # "$i$f$mapNotNull":I
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapNotNullTo":I
    move-object v1, v3

    check-cast v1, Ljava/util/List;

    .line 2244
    nop

    .line 1204
    .end local v16    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v20    # "$i$f$mapNotNull":I
    nop

    .line 1213
    .local v1, "placements":Ljava/util/List;
    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->composite(Ljava/util/List;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-result-object v2

    return-object v2
.end method

.method private final renderStaticNpc(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;[B[BZZZ)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .locals 22
    .param p1, "layout"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .param p2, "graphics"    # [B
    .param p3, "palette"    # [B
    .param p4, "oneDimensional"    # Z
    .param p5, "flipX"    # Z
    .param p6, "flipY"    # Z

    .line 991
    const v0, 0x8000

    new-array v0, v0, [B

    .line 992
    .local v0, "staticVram":[B
    const/16 v6, 0xe

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v1, p2

    move-object v2, v0

    invoke-static/range {v1 .. v7}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 993
    const/16 v1, 0x200

    new-array v9, v1, [B

    .line 994
    .local v9, "staticPalettes":[B
    const/16 v1, 0x20

    move-object/from16 v10, p3

    array-length v2, v10

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v7, 0x6

    const/4 v8, 0x0

    move-object/from16 v2, p3

    move-object v3, v9

    invoke-static/range {v2 .. v8}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 995
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;

    .line 996
    nop

    .line 997
    nop

    .line 998
    nop

    .line 999
    nop

    .line 1000
    nop

    .line 1001
    nop

    .line 1002
    nop

    .line 1003
    nop

    .line 1004
    nop

    .line 995
    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object v11, v2

    move-object/from16 v12, p1

    move/from16 v17, p5

    move/from16 v18, p6

    invoke-direct/range {v11 .. v20}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;IIIIZZZI)V

    .line 1006
    .local v2, "instance":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;->getParts()Ljava/util/List;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 2139
    .local v8, "$i$f$mapNotNull":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object v11, v1

    check-cast v11, Ljava/util/Collection;

    .local v11, "destination$iv$iv":Ljava/util/Collection;
    move-object v12, v7

    .local v12, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 2147
    .local v13, "$i$f$mapNotNullTo":I
    move-object v14, v12

    .local v14, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 2148
    .local v15, "$i$f$forEach":I
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .local v17, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v18, v17

    .local v18, "element$iv$iv":Ljava/lang/Object;
    const/16 v19, 0x0

    .line 2147
    .local v19, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v20, v18

    check-cast v20, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;

    .local v20, "part":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;
    const/16 v21, 0x0

    .line 1007
    .local v21, "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderStaticNpc$placements$1":I
    move-object/from16 v1, p0

    move-object/from16 v3, v20

    move-object v4, v9

    move/from16 v5, p4

    move-object v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->createPlacement(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameInstance;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;[BZ[B)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$Placement;

    move-result-object v1

    .line 2147
    .end local v20    # "part":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FramePart;
    .end local v21    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$renderStaticNpc$placements$1":I
    if-eqz v1, :cond_0

    .line 2149
    .local v1, "it$iv$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 2147
    .local v3, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v11, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2148
    .end local v1    # "it$iv$iv":Ljava/lang/Object;
    .end local v3    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v18    # "element$iv$iv":Ljava/lang/Object;
    .end local v19    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_0
    nop

    .end local v17    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_0

    .line 2150
    :cond_1
    nop

    .line 2151
    .end local v14    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$forEach":I
    nop

    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$mapNotNullTo":I
    move-object v1, v11

    check-cast v1, Ljava/util/List;

    .line 2139
    nop

    .line 1006
    .end local v7    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapNotNull":I
    nop

    .line 1009
    .local v1, "placements":Ljava/util/List;
    move-object/from16 v3, p0

    invoke-direct {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->composite(Ljava/util/List;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-result-object v11

    if-eqz v11, :cond_2

    const/16 v16, 0x7

    const/16 v17, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    invoke-static/range {v11 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;->copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;Landroid/graphics/Bitmap;IIZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-result-object v4

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    return-object v4
.end method

.method static synthetic renderStaticNpc$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;[B[BZZZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .locals 9

    .line 983
    and-int/lit8 v0, p7, 0x10

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 988
    move v7, v1

    goto :goto_0

    .line 983
    :cond_0
    move v7, p5

    :goto_0
    and-int/lit8 v0, p7, 0x20

    if-eqz v0, :cond_1

    .line 989
    move v8, v1

    goto :goto_1

    .line 983
    :cond_1
    move v8, p6

    :goto_1
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->renderStaticNpc(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;[B[BZZZ)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-result-object v0

    return-object v0
.end method

.method private final requiredFrames(Ljava/util/List;Ljava/util/Map;)Ljava/util/Set;
    .locals 21
    .param p1, "actors"    # Ljava/util/List;
    .param p2, "extrasByActor"    # Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;",
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            "+",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;",
            ">;>;)",
            "Ljava/util/Set<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;",
            ">;"
        }
    .end annotation

    .line 1028
    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/collections/SetsKt;->createSetBuilder()Ljava/util/Set;

    move-result-object v1

    move-object v2, v1

    .local v2, "$this$requiredFrames_u24lambda_u24135":Ljava/util/Set;
    const/4 v3, 0x0

    .line 1029
    .local v3, "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    move-object/from16 v4, p1

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 2152
    .local v5, "$i$f$forEach":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v8, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/4 v9, 0x0

    .line 1030
    .local v9, "$i$a$-forEach-MinishCapActorSpriteReader$requiredFrames$1$1":I
    nop

    .line 1031
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getExtraSpriteIndex()I

    move-result v10

    if-nez v10, :cond_0

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteIndex()I

    move-result v10

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFrameIndex()I

    move-result v11

    invoke-direct {v0, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->validFrame(II)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 1032
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteIndex()I

    move-result v11

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFrameIndex()I

    move-result v12

    invoke-direct {v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;-><init>(II)V

    invoke-interface {v2, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v10, p2

    move/from16 v17, v3

    move-object/from16 v18, v4

    move/from16 v19, v5

    goto/16 :goto_3

    .line 1034
    :cond_0
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getExtraSpriteIndex()I

    move-result v10

    if-lez v10, :cond_7

    .line 1035
    move-object/from16 v10, p2

    invoke-interface {v10, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    if-nez v11, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v11

    :cond_1
    check-cast v11, Ljava/lang/Iterable;

    .local v11, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 2153
    .local v12, "$i$f$forEach":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_6

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;

    .local v15, "part":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;
    const/16 v16, 0x0

    .line 1036
    .local v16, "$i$a$-forEach-MinishCapActorSpriteReader$requiredFrames$1$1$1":I
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getStatus()I

    move-result v17

    and-int/lit8 v17, v17, 0x2

    if-eqz v17, :cond_4

    .line 1037
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getEntityPointer()J

    move-result-wide v17

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v19

    cmp-long v17, v17, v19

    if-nez v17, :cond_3

    move/from16 v17, v3

    .end local v3    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .local v17, "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteIndex()I

    move-result v3

    move-object/from16 v18, v4

    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v18, "$this$forEach$iv":Ljava/lang/Iterable;
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFrameIndex()I

    move-result v4

    invoke-direct {v0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->validFrame(II)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1038
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteIndex()I

    move-result v4

    move/from16 v19, v5

    .end local v5    # "$i$f$forEach":I
    .local v19, "$i$f$forEach":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFrameIndex()I

    move-result v5

    invoke-direct {v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;-><init>(II)V

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1037
    .end local v19    # "$i$f$forEach":I
    .restart local v5    # "$i$f$forEach":I
    :cond_2
    move/from16 v19, v5

    .end local v5    # "$i$f$forEach":I
    .restart local v19    # "$i$f$forEach":I
    goto :goto_2

    .end local v17    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .end local v18    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$forEach":I
    .restart local v3    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .restart local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v5    # "$i$f$forEach":I
    :cond_3
    move/from16 v17, v3

    move-object/from16 v18, v4

    move/from16 v19, v5

    .end local v3    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$forEach":I
    .restart local v17    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .restart local v18    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v19    # "$i$f$forEach":I
    goto :goto_2

    .line 1040
    .end local v17    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .end local v18    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$forEach":I
    .restart local v3    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .restart local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v5    # "$i$f$forEach":I
    :cond_4
    move/from16 v17, v3

    move-object/from16 v18, v4

    move/from16 v19, v5

    .end local v3    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$forEach":I
    .restart local v17    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .restart local v18    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v19    # "$i$f$forEach":I
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getSpriteIndex()I

    move-result v3

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getFrameIndex()I

    move-result v4

    invoke-direct {v0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->validFrame(II)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 1041
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getSpriteIndex()I

    move-result v4

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;->getFrameIndex()I

    move-result v5

    invoke-direct {v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;-><init>(II)V

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1043
    :cond_5
    :goto_2
    nop

    .line 2153
    .end local v15    # "part":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ExtraPart;
    .end local v16    # "$i$a$-forEach-MinishCapActorSpriteReader$requiredFrames$1$1$1":I
    move/from16 v3, v17

    move-object/from16 v4, v18

    move/from16 v5, v19

    .end local v14    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 2154
    .end local v17    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .end local v18    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$forEach":I
    .restart local v3    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .restart local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v5    # "$i$f$forEach":I
    :cond_6
    move/from16 v17, v3

    move-object/from16 v18, v4

    move/from16 v19, v5

    .end local v3    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$forEach":I
    .restart local v17    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .restart local v18    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v19    # "$i$f$forEach":I
    goto :goto_3

    .line 1034
    .end local v11    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$forEach":I
    .end local v17    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .end local v18    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$forEach":I
    .restart local v3    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .restart local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v5    # "$i$f$forEach":I
    :cond_7
    move-object/from16 v10, p2

    move/from16 v17, v3

    move-object/from16 v18, v4

    move/from16 v19, v5

    .line 1046
    .end local v3    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$forEach":I
    .restart local v17    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .restart local v18    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v19    # "$i$f$forEach":I
    :goto_3
    nop

    .line 2152
    .end local v8    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v9    # "$i$a$-forEach-MinishCapActorSpriteReader$requiredFrames$1$1":I
    move/from16 v3, v17

    move-object/from16 v4, v18

    move/from16 v5, v19

    .end local v7    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_0

    .line 2155
    .end local v17    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .end local v18    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$forEach":I
    .restart local v3    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    .restart local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v5    # "$i$f$forEach":I
    :cond_8
    nop

    .line 1047
    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$forEach":I
    nop

    .line 1028
    .end local v2    # "$this$requiredFrames_u24lambda_u24135":Ljava/util/Set;
    .end local v3    # "$i$a$-buildSet-MinishCapActorSpriteReader$requiredFrames$1":I
    invoke-static {v1}, Lkotlin/collections/SetsKt;->build(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 1047
    return-object v1
.end method

.method private final resolveStaticCompositeNpcSources(Ljava/util/List;)V
    .locals 84
    .param p1, "keys"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;",
            ">;)V"
        }
    .end annotation

    .line 505
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 1898
    .local v2, "$i$f$filter":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1899
    .local v5, "$i$f$filterTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv$iv":Ljava/lang/Object;
    move-object v10, v7

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    const/4 v11, 0x0

    .line 506
    .local v11, "$i$a$-filter-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$unresolved$1":I
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticCompositeNpcSources:Ljava/util/Map;

    invoke-interface {v12, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticCompositeNpcs:Ljava/util/Set;

    invoke-interface {v12, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1

    const/4 v8, 0x1

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    .line 1899
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v11    # "$i$a$-filter-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$unresolved$1":I
    :goto_1
    if-eqz v8, :cond_0

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1900
    .end local v7    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterTo":I
    check-cast v3, Ljava/util/List;

    .line 1898
    nop

    .line 505
    .end local v1    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$filter":I
    move-object v1, v3

    .line 508
    .local v1, "unresolved":Ljava/util/List;
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    return-void

    .line 510
    :cond_3
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 1901
    .local v3, "$i$f$mapNotNull":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1909
    .local v6, "$i$f$mapNotNullTo":I
    move-object v7, v5

    .local v7, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 1910
    .local v10, "$i$f$forEach":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v14, v12

    .local v14, "element$iv$iv":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 1909
    .local v15, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object v13, v14

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v13, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    const/16 v17, 0x0

    .line 511
    .local v17, "$i$a$-mapNotNull-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$recipes$1":I
    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticCompositeRecipe(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;

    move-result-object v18

    if-eqz v18, :cond_5

    move-object/from16 v19, v18

    .line 1694
    .local v19, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    const/16 v18, 0x0

    .line 511
    .local v18, "$i$a$-let-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$recipes$1$1":I
    move-object/from16 v8, v19

    .end local v19    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    invoke-static {v13, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v18    # "$i$a$-let-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$recipes$1$1":I
    if-nez v8, :cond_4

    goto :goto_3

    :cond_4
    move-object/from16 v16, v8

    goto :goto_4

    :cond_5
    :goto_3
    move-object v8, v0

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;

    .local v8, "$this$resolveStaticCompositeNpcSources_u24lambda_u2459_u24lambda_u2458":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;
    const/16 v18, 0x0

    .line 512
    .local v18, "$i$a$-run-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$recipes$1$2":I
    iget-object v9, v8, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticCompositeNpcs:Ljava/util/Set;

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 513
    nop

    .line 511
    .end local v8    # "$this$resolveStaticCompositeNpcSources_u24lambda_u2459_u24lambda_u2458":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;
    .end local v18    # "$i$a$-run-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$recipes$1$2":I
    const/16 v16, 0x0

    .line 514
    :goto_4
    nop

    .line 1909
    .end local v13    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v17    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$recipes$1":I
    if-eqz v16, :cond_6

    move-object/from16 v8, v16

    .line 1911
    .local v8, "it$iv$iv":Ljava/lang/Object;
    const/4 v9, 0x0

    .line 1909
    .local v9, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1910
    .end local v8    # "it$iv$iv":Ljava/lang/Object;
    .end local v9    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v14    # "element$iv$iv":Ljava/lang/Object;
    .end local v15    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_6
    nop

    .end local v12    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_2

    .line 1912
    :cond_7
    nop

    .line 1913
    .end local v7    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$forEach":I
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapNotNullTo":I
    check-cast v4, Ljava/util/List;

    .line 1901
    nop

    .end local v2    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$mapNotNull":I
    check-cast v4, Ljava/lang/Iterable;

    .line 515
    invoke-static {v4}, Lkotlin/collections/MapsKt;->toMap(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v2

    .line 510
    nop

    .line 516
    .local v2, "recipes":Ljava/util/Map;
    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_8

    return-void

    .line 518
    :cond_8
    move-object v3, v2

    .local v3, "$this$mapValues$iv":Ljava/util/Map;
    const/4 v4, 0x0

    .line 1914
    .local v4, "$i$f$mapValues":I
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v6

    invoke-static {v6}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v5, Ljava/util/Map;

    .local v5, "destination$iv$iv":Ljava/util/Map;
    move-object v6, v3

    .local v6, "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    const/4 v7, 0x0

    .line 1915
    .local v7, "$i$f$mapValuesTo":I
    invoke-interface {v6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$associateByTo$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 1916
    .local v9, "$i$f$associateByTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_5
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const/16 v12, 0x8

    if-eqz v11, :cond_a

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 1917
    .local v11, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v13, v11

    check-cast v13, Ljava/util/Map$Entry;

    .local v13, "it$iv$iv":Ljava/util/Map$Entry;
    const/4 v14, 0x0

    .line 1915
    .local v14, "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1$iv$iv":I
    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    .line 1917
    .end local v13    # "it$iv$iv":Ljava/util/Map$Entry;
    .end local v14    # "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1$iv$iv":I
    move-object v14, v11

    check-cast v14, Ljava/util/Map$Entry;

    const/4 v15, 0x0

    .line 518
    .local v15, "$i$a$-mapValues-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$definitionAddresses$1":I
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v17, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;

    .line 519
    .local v14, "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getDefinitionAddress()Ljava/lang/Long;

    move-result-object v18

    if-eqz v18, :cond_9

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Long;->longValue()J

    move-result-wide v21

    move-object/from16 v18, v3

    move-wide/from16 v82, v21

    move/from16 v21, v4

    move-wide/from16 v3, v82

    goto :goto_6

    :cond_9
    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getId()I

    move-result v18

    mul-int/lit8 v12, v18, 0x8

    move-object/from16 v18, v3

    move/from16 v21, v4

    .end local v3    # "$this$mapValues$iv":Ljava/util/Map;
    .end local v4    # "$i$f$mapValues":I
    .local v18, "$this$mapValues$iv":Ljava/util/Map;
    .local v21, "$i$f$mapValues":I
    int-to-long v3, v12

    const-wide/32 v22, 0x8114ae4

    add-long v3, v3, v22

    .end local v14    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v15    # "$i$a$-mapValues-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$definitionAddresses$1":I
    .end local v17    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    :goto_6
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 1917
    invoke-interface {v5, v13, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v3, v18

    move/from16 v4, v21

    goto :goto_5

    .line 1919
    .end local v11    # "element$iv$iv$iv":Ljava/lang/Object;
    .end local v18    # "$this$mapValues$iv":Ljava/util/Map;
    .end local v21    # "$i$f$mapValues":I
    .restart local v3    # "$this$mapValues$iv":Ljava/util/Map;
    .restart local v4    # "$i$f$mapValues":I
    :cond_a
    move-object/from16 v18, v3

    move/from16 v21, v4

    .line 1915
    .end local v3    # "$this$mapValues$iv":Ljava/util/Map;
    .end local v4    # "$i$f$mapValues":I
    .end local v8    # "$this$associateByTo$iv$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$associateByTo":I
    .restart local v18    # "$this$mapValues$iv":Ljava/util/Map;
    .restart local v21    # "$i$f$mapValues":I
    nop

    .line 1914
    .end local v5    # "destination$iv$iv":Ljava/util/Map;
    .end local v6    # "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    .end local v7    # "$i$f$mapValuesTo":I
    nop

    .line 518
    .end local v18    # "$this$mapValues$iv":Ljava/util/Map;
    .end local v21    # "$i$f$mapValues":I
    move-object v3, v5

    .line 521
    .local v3, "definitionAddresses":Ljava/util/Map;
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 522
    nop

    .local v4, "$this$flatMap$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1920
    .local v5, "$i$f$flatMap":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 1921
    .local v8, "$i$f$flatMapTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_b

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 1922
    .local v10, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;

    .local v11, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    const/4 v13, 0x0

    .line 522
    .local v13, "$i$a$-flatMap-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$spritePointerAddresses$1":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getPartSpriteIndices()Ljava/util/List;

    move-result-object v14

    check-cast v14, Ljava/lang/Iterable;

    .line 1922
    .end local v11    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v13    # "$i$a$-flatMap-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$spritePointerAddresses$1":I
    move-object v11, v14

    .line 1923
    .local v11, "list$iv$iv":Ljava/lang/Iterable;
    invoke-static {v6, v11}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    goto :goto_7

    .line 1925
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    .end local v11    # "list$iv$iv":Ljava/lang/Iterable;
    :cond_b
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$flatMapTo":I
    check-cast v6, Ljava/util/List;

    .line 1920
    nop

    .end local v4    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$flatMap":I
    check-cast v6, Ljava/lang/Iterable;

    .line 523
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 524
    nop

    .local v4, "$this$associateWith$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1926
    .local v5, "$i$f$associateWith":I
    new-instance v6, Ljava/util/LinkedHashMap;

    const/16 v7, 0xa

    invoke-static {v4, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-static {v8}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v8

    const/16 v9, 0x10

    invoke-static {v8, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v8

    invoke-direct {v6, v8}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 1927
    .local v6, "result$iv":Ljava/util/LinkedHashMap;
    move-object v8, v4

    .local v8, "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 1928
    .local v10, "$i$f$associateWithTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_8
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_c

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 1929
    .local v13, "element$iv$iv":Ljava/lang/Object;
    move-object v14, v6

    check-cast v14, Ljava/util/Map;

    move-object v15, v13

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v15

    .local v15, "spriteIndex":I
    const/16 v17, 0x0

    .line 525
    .local v17, "$i$a$-associateWith-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$spritePointerAddresses$2":I
    mul-int/lit8 v7, v15, 0x10

    move/from16 v22, v10

    .end local v10    # "$i$f$associateWithTo":I
    .local v22, "$i$f$associateWithTo":I
    int-to-long v9, v7

    const-wide/32 v23, 0x80029b4

    add-long v9, v9, v23

    .end local v15    # "spriteIndex":I
    .end local v17    # "$i$a$-associateWith-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$spritePointerAddresses$2":I
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 1929
    invoke-interface {v14, v13, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v10, v22

    const/16 v7, 0xa

    const/16 v9, 0x10

    goto :goto_8

    .line 1931
    .end local v13    # "element$iv$iv":Ljava/lang/Object;
    .end local v22    # "$i$f$associateWithTo":I
    .restart local v10    # "$i$f$associateWithTo":I
    :cond_c
    move/from16 v22, v10

    .end local v10    # "$i$f$associateWithTo":I
    .restart local v22    # "$i$f$associateWithTo":I
    move-object v7, v6

    check-cast v7, Ljava/util/Map;

    .line 1927
    .end local v8    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .end local v22    # "$i$f$associateWithTo":I
    nop

    .line 524
    .end local v4    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$associateWith":I
    .end local v6    # "result$iv":Ljava/util/LinkedHashMap;
    nop

    .line 521
    move-object v4, v7

    .line 527
    .local v4, "spritePointerAddresses":Ljava/util/Map;
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v5

    move-object v6, v5

    .local v6, "$this$resolveStaticCompositeNpcSources_u24lambda_u2467":Ljava/util/List;
    const/4 v7, 0x0

    .line 528
    .local v7, "$i$a$-buildList-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$metadataRequests$1":I
    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    invoke-static {v8}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 1932
    .local v9, "$i$f$forEach":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_9
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_d

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv":Ljava/lang/Object;
    move-object v13, v11

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->longValue()J

    move-result-wide v13

    .local v13, "it":J
    const/4 v15, 0x0

    .line 528
    .local v15, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$metadataRequests$1$1":I
    move-object/from16 v17, v1

    .end local v1    # "unresolved":Ljava/util/List;
    .local v17, "unresolved":Ljava/util/List;
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    move/from16 v22, v7

    .end local v7    # "$i$a$-buildList-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$metadataRequests$1":I
    .local v22, "$i$a$-buildList-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$metadataRequests$1":I
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v1, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1932
    .end local v13    # "it":J
    .end local v15    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$metadataRequests$1$1":I
    move-object/from16 v1, v17

    move/from16 v7, v22

    .end local v11    # "element$iv":Ljava/lang/Object;
    goto :goto_9

    .line 1933
    .end local v17    # "unresolved":Ljava/util/List;
    .end local v22    # "$i$a$-buildList-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$metadataRequests$1":I
    .restart local v1    # "unresolved":Ljava/util/List;
    .restart local v7    # "$i$a$-buildList-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$metadataRequests$1":I
    :cond_d
    move-object/from16 v17, v1

    move/from16 v22, v7

    .line 529
    .end local v1    # "unresolved":Ljava/util/List;
    .end local v7    # "$i$a$-buildList-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$metadataRequests$1":I
    .end local v8    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$forEach":I
    .restart local v17    # "unresolved":Ljava/util/List;
    .restart local v22    # "$i$a$-buildList-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$metadataRequests$1":I
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$distinctBy$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1934
    .local v7, "$i$f$distinctBy":I
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    .line 1935
    .local v8, "set$iv":Ljava/util/HashSet;
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 1936
    .local v9, "list$iv":Ljava/util/ArrayList;
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_e
    :goto_a
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_f

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 1937
    .local v11, "e$iv":Ljava/lang/Object;
    move-object v13, v11

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;

    .local v13, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    const/4 v14, 0x0

    .line 529
    .local v14, "$i$a$-distinctBy-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$metadataRequests$1$2":I
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getSpriteLoadData()J

    move-result-wide v13

    .end local v13    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v14    # "$i$a$-distinctBy-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$metadataRequests$1$2":I
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    .line 1937
    nop

    .line 1938
    .local v13, "key$iv":Ljava/lang/Object;
    invoke-virtual {v8, v13}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_e

    .line 1939
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 1941
    .end local v11    # "e$iv":Ljava/lang/Object;
    .end local v13    # "key$iv":Ljava/lang/Object;
    :cond_f
    move-object v1, v9

    check-cast v1, Ljava/util/List;

    .end local v1    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$distinctBy":I
    .end local v8    # "set$iv":Ljava/util/HashSet;
    .end local v9    # "list$iv":Ljava/util/ArrayList;
    check-cast v1, Ljava/lang/Iterable;

    .line 529
    nop

    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1942
    .local v7, "$i$f$forEach":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_b
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x4

    if-eqz v9, :cond_10

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv":Ljava/lang/Object;
    move-object v11, v9

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;

    .local v11, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    const/4 v13, 0x0

    .line 530
    .local v13, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$metadataRequests$1$3":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getSpriteLoadData()J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getPartCount()I

    move-result v15

    mul-int/2addr v15, v10

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v14, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    invoke-interface {v6, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 531
    nop

    .line 1942
    .end local v11    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v13    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$metadataRequests$1$3":I
    nop

    .end local v9    # "element$iv":Ljava/lang/Object;
    goto :goto_b

    .line 1943
    :cond_10
    nop

    .line 532
    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEach":I
    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .restart local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1944
    .restart local v7    # "$i$f$forEach":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_c
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_11

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .restart local v9    # "element$iv":Ljava/lang/Object;
    move-object v11, v9

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->longValue()J

    move-result-wide v13

    .local v13, "it":J
    const/4 v11, 0x0

    .line 532
    .local v11, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$metadataRequests$1$4":I
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    const/16 v21, 0x10

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v15, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1944
    .end local v11    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$metadataRequests$1$4":I
    .end local v13    # "it":J
    const/16 v12, 0x8

    .end local v9    # "element$iv":Ljava/lang/Object;
    goto :goto_c

    .line 1945
    :cond_11
    nop

    .line 533
    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEach":I
    nop

    .line 527
    .end local v6    # "$this$resolveStaticCompositeNpcSources_u24lambda_u2467":Ljava/util/List;
    .end local v22    # "$i$a$-buildList-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$metadataRequests$1":I
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 534
    .local v1, "metadataRequests":Ljava/util/List;
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v28, 0x2

    const/16 v29, 0x0

    const-wide/16 v26, 0x0

    move-object/from16 v24, v5

    move-object/from16 v25, v1

    invoke-static/range {v24 .. v29}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v5

    .line 535
    .local v5, "metadata":Ljava/util/Map;
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 536
    .local v6, "pointers":Ljava/util/HashMap;
    move-object v7, v4

    .local v7, "$this$forEach$iv":Ljava/util/Map;
    const/4 v8, 0x0

    .line 1946
    .local v8, "$i$f$forEach":I
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_d
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_17

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    .local v11, "element$iv":Ljava/util/Map$Entry;
    const/4 v12, 0x0

    .line 536
    .local v12, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$1":I
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    .local v13, "spriteIndex":I
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->longValue()J

    move-result-wide v14

    .line 537
    .local v14, "address":J
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v5, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    .line 538
    .local v10, "bytes":[B
    if-eqz v10, :cond_16

    move-object/from16 v24, v1

    .end local v1    # "metadataRequests":Ljava/util/List;
    .local v24, "metadataRequests":Ljava/util/List;
    array-length v1, v10

    move-object/from16 v25, v7

    const/16 v7, 0x10

    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .local v25, "$this$forEach$iv":Ljava/util/Map;
    if-lt v1, v7, :cond_15

    .line 539
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;

    const/4 v7, 0x0

    invoke-direct {v0, v10, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u32([BI)J

    move-result-wide v27

    const/4 v7, 0x4

    invoke-direct {v0, v10, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u32([BI)J

    move-result-wide v29

    const/16 v7, 0x8

    invoke-direct {v0, v10, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u32([BI)J

    move-result-wide v31

    move-object/from16 v26, v1

    invoke-direct/range {v26 .. v32}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;-><init>(JJJ)V

    .line 542
    .local v1, "value":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v7}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v26

    invoke-virtual {v7}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v28

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;->getFrames()J

    move-result-wide v30

    cmp-long v7, v26, v30

    if-gtz v7, :cond_12

    cmp-long v7, v30, v28

    if-gtz v7, :cond_12

    const/4 v7, 0x1

    goto :goto_e

    :cond_12
    const/4 v7, 0x0

    :goto_e
    if-eqz v7, :cond_14

    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v7}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v26

    invoke-virtual {v7}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v28

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;->getGraphics()J

    move-result-wide v30

    cmp-long v7, v26, v30

    if-gtz v7, :cond_13

    cmp-long v7, v30, v28

    if-gtz v7, :cond_13

    const/4 v7, 0x1

    goto :goto_f

    :cond_13
    const/4 v7, 0x0

    :goto_f
    if-eqz v7, :cond_14

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 543
    move/from16 v26, v8

    .end local v8    # "$i$f$forEach":I
    .local v26, "$i$f$forEach":I
    move-object v8, v6

    check-cast v8, Ljava/util/Map;

    invoke-interface {v8, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    .line 542
    .end local v26    # "$i$f$forEach":I
    .restart local v8    # "$i$f$forEach":I
    :cond_14
    move/from16 v26, v8

    .end local v8    # "$i$f$forEach":I
    .restart local v26    # "$i$f$forEach":I
    goto :goto_10

    .line 538
    .end local v1    # "value":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .end local v26    # "$i$f$forEach":I
    .restart local v8    # "$i$f$forEach":I
    :cond_15
    move/from16 v26, v8

    .end local v8    # "$i$f$forEach":I
    .restart local v26    # "$i$f$forEach":I
    goto :goto_10

    .end local v24    # "metadataRequests":Ljava/util/List;
    .end local v25    # "$this$forEach$iv":Ljava/util/Map;
    .end local v26    # "$i$f$forEach":I
    .local v1, "metadataRequests":Ljava/util/List;
    .restart local v7    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v8    # "$i$f$forEach":I
    :cond_16
    move-object/from16 v24, v1

    move-object/from16 v25, v7

    move/from16 v26, v8

    .line 546
    .end local v1    # "metadataRequests":Ljava/util/List;
    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .end local v8    # "$i$f$forEach":I
    .end local v10    # "bytes":[B
    .restart local v24    # "metadataRequests":Ljava/util/List;
    .restart local v25    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v26    # "$i$f$forEach":I
    :goto_10
    nop

    .line 1946
    .end local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$1":I
    .end local v13    # "spriteIndex":I
    .end local v14    # "address":J
    move-object/from16 v1, v24

    move-object/from16 v7, v25

    move/from16 v8, v26

    const/4 v10, 0x4

    .end local v11    # "element$iv":Ljava/util/Map$Entry;
    goto/16 :goto_d

    .line 1947
    .end local v24    # "metadataRequests":Ljava/util/List;
    .end local v25    # "$this$forEach$iv":Ljava/util/Map;
    .end local v26    # "$i$f$forEach":I
    .restart local v1    # "metadataRequests":Ljava/util/List;
    .restart local v7    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v8    # "$i$f$forEach":I
    :cond_17
    move-object/from16 v24, v1

    move-object/from16 v25, v7

    move/from16 v26, v8

    .line 548
    .end local v1    # "metadataRequests":Ljava/util/List;
    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .end local v8    # "$i$f$forEach":I
    .restart local v24    # "metadataRequests":Ljava/util/List;
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 549
    .local v1, "validated":Ljava/util/LinkedHashMap;
    move-object v7, v2

    .restart local v7    # "$this$forEach$iv":Ljava/util/Map;
    const/4 v8, 0x0

    .line 1948
    .restart local v8    # "$i$f$forEach":I
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_11
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_34

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    .local v10, "element$iv":Ljava/util/Map$Entry;
    const/4 v12, 0x0

    .line 549
    .local v12, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v13, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;

    .line 550
    .local v14, "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    invoke-static {v3, v13}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    invoke-interface {v5, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [B

    .line 551
    if-eqz v15, :cond_33

    .line 550
    nop

    .line 551
    move-object/from16 v25, v15

    .line 1694
    .local v25, "it":[B
    const/16 v26, 0x0

    .line 551
    .local v26, "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2$definition$1":I
    move-object/from16 v11, v25

    move-object/from16 v25, v2

    .end local v2    # "recipes":Ljava/util/Map;
    .local v11, "it":[B
    .local v25, "recipes":Ljava/util/Map;
    array-length v2, v11

    move-object/from16 v28, v3

    const/16 v3, 0x8

    .end local v3    # "definitionAddresses":Ljava/util/Map;
    .local v28, "definitionAddresses":Ljava/util/Map;
    if-lt v2, v3, :cond_18

    const/4 v2, 0x1

    goto :goto_12

    :cond_18
    const/4 v2, 0x0

    .end local v11    # "it":[B
    .end local v26    # "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2$definition$1":I
    :goto_12
    if-eqz v2, :cond_19

    goto :goto_13

    :cond_19
    const/4 v15, 0x0

    .line 550
    :goto_13
    if-eqz v15, :cond_32

    move-object v2, v15

    .line 553
    .local v2, "definition":[B
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getSpriteLoadData()J

    move-result-wide v29

    invoke-static/range {v29 .. v30}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 554
    if-eqz v3, :cond_31

    .line 553
    nop

    .line 554
    move-object v11, v3

    .line 1694
    .restart local v11    # "it":[B
    const/4 v15, 0x0

    .line 554
    .local v15, "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2$loadData$1":I
    move-object/from16 v26, v3

    array-length v3, v11

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getPartCount()I

    move-result v29

    move-object/from16 v30, v7

    const/16 v22, 0x4

    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .local v30, "$this$forEach$iv":Ljava/util/Map;
    mul-int/lit8 v7, v29, 0x4

    if-lt v3, v7, :cond_1a

    const/4 v3, 0x1

    goto :goto_14

    :cond_1a
    const/4 v3, 0x0

    .end local v11    # "it":[B
    .end local v15    # "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2$loadData$1":I
    :goto_14
    if-eqz v3, :cond_1b

    move-object/from16 v3, v26

    goto :goto_15

    :cond_1b
    const/4 v3, 0x0

    .line 553
    :goto_15
    if-eqz v3, :cond_30

    .line 556
    .local v3, "loadData":[B
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getPartSpriteIndices()Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$all$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 1949
    .local v11, "$i$f$all":I
    instance-of v15, v7, Ljava/util/Collection;

    if-eqz v15, :cond_1c

    move-object v15, v7

    check-cast v15, Ljava/util/Collection;

    invoke-interface {v15}, Ljava/util/Collection;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_1c

    move-object/from16 v34, v4

    const/4 v4, 0x1

    goto :goto_19

    .line 1950
    :cond_1c
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_16
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v26

    if-eqz v26, :cond_21

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v26

    .local v26, "element$iv":Ljava/lang/Object;
    move-object/from16 v29, v26

    check-cast v29, Ljava/lang/Number;

    invoke-virtual/range {v29 .. v29}, Ljava/lang/Number;->intValue()I

    move-result v29

    .local v29, "spriteIndex":I
    const/16 v31, 0x0

    .line 557
    .local v31, "$i$a$-all-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2$completePointerRecords$1":I
    move-object/from16 v32, v7

    .end local v7    # "$this$all$iv":Ljava/lang/Iterable;
    .local v32, "$this$all$iv":Ljava/lang/Iterable;
    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v4, v7}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    if-eqz v7, :cond_1e

    array-length v7, v7

    .local v7, "it":I
    const/16 v33, 0x0

    .line 558
    .local v33, "$i$a$-let-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2$completePointerRecords$1$1":I
    move-object/from16 v34, v4

    const/16 v4, 0x10

    .end local v4    # "spritePointerAddresses":Ljava/util/Map;
    .local v34, "spritePointerAddresses":Ljava/util/Map;
    if-lt v7, v4, :cond_1d

    const/4 v4, 0x1

    goto :goto_17

    :cond_1d
    const/4 v4, 0x0

    .line 557
    .end local v7    # "it":I
    .end local v33    # "$i$a$-let-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2$completePointerRecords$1$1":I
    :goto_17
    nop

    .line 559
    nop

    .line 557
    const/4 v7, 0x1

    if-ne v4, v7, :cond_1f

    const/4 v4, 0x1

    goto :goto_18

    .end local v34    # "spritePointerAddresses":Ljava/util/Map;
    .restart local v4    # "spritePointerAddresses":Ljava/util/Map;
    :cond_1e
    move-object/from16 v34, v4

    .end local v4    # "spritePointerAddresses":Ljava/util/Map;
    .restart local v34    # "spritePointerAddresses":Ljava/util/Map;
    :cond_1f
    const/4 v4, 0x0

    .line 559
    :goto_18
    nop

    .line 1950
    .end local v29    # "spriteIndex":I
    .end local v31    # "$i$a$-all-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2$completePointerRecords$1":I
    if-nez v4, :cond_20

    const/4 v4, 0x0

    goto :goto_19

    :cond_20
    move-object/from16 v7, v32

    move-object/from16 v4, v34

    goto :goto_16

    .line 1951
    .end local v26    # "element$iv":Ljava/lang/Object;
    .end local v32    # "$this$all$iv":Ljava/lang/Iterable;
    .end local v34    # "spritePointerAddresses":Ljava/util/Map;
    .restart local v4    # "spritePointerAddresses":Ljava/util/Map;
    .local v7, "$this$all$iv":Ljava/lang/Iterable;
    :cond_21
    move-object/from16 v34, v4

    move-object/from16 v32, v7

    .end local v4    # "spritePointerAddresses":Ljava/util/Map;
    .end local v7    # "$this$all$iv":Ljava/lang/Iterable;
    .restart local v32    # "$this$all$iv":Ljava/lang/Iterable;
    .restart local v34    # "spritePointerAddresses":Ljava/util/Map;
    const/4 v4, 0x1

    .line 556
    .end local v11    # "$i$f$all":I
    .end local v32    # "$this$all$iv":Ljava/lang/Iterable;
    :goto_19
    nop

    .line 561
    .local v4, "completePointerRecords":Z
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getSpriteIndex()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;

    .line 562
    .local v7, "primaryPointers":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getPartSpriteIndices()Ljava/util/List;

    move-result-object v11

    check-cast v11, Ljava/lang/Iterable;

    .local v11, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 1952
    .local v15, "$i$f$any":I
    move-object/from16 v26, v5

    .end local v5    # "metadata":Ljava/util/Map;
    .local v26, "metadata":Ljava/util/Map;
    instance-of v5, v11, Ljava/util/Collection;

    if-eqz v5, :cond_22

    move-object v5, v11

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_22

    move/from16 v35, v8

    const/4 v5, 0x0

    goto :goto_1b

    .line 1953
    :cond_22
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v29

    if-eqz v29, :cond_24

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v29

    .local v29, "element$iv":Ljava/lang/Object;
    move-object/from16 v31, v29

    check-cast v31, Ljava/lang/Number;

    invoke-virtual/range {v31 .. v31}, Ljava/lang/Number;->intValue()I

    move-result v31

    .local v31, "it":I
    const/16 v32, 0x0

    .line 562
    .local v32, "$i$a$-any-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2$1":I
    move-object/from16 v33, v5

    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move/from16 v35, v8

    .end local v8    # "$i$f$forEach":I
    .local v35, "$i$f$forEach":I
    move-object v8, v6

    check-cast v8, Ljava/util/Map;

    invoke-interface {v8, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    .line 1953
    .end local v31    # "it":I
    .end local v32    # "$i$a$-any-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2$1":I
    if-nez v5, :cond_23

    const/4 v5, 0x1

    goto :goto_1b

    :cond_23
    move-object/from16 v5, v33

    move/from16 v8, v35

    goto :goto_1a

    .line 1954
    .end local v29    # "element$iv":Ljava/lang/Object;
    .end local v35    # "$i$f$forEach":I
    .restart local v8    # "$i$f$forEach":I
    :cond_24
    move/from16 v35, v8

    .end local v8    # "$i$f$forEach":I
    .restart local v35    # "$i$f$forEach":I
    const/4 v5, 0x0

    .line 562
    .end local v11    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$any":I
    :goto_1b
    if-nez v5, :cond_2e

    if-eqz v7, :cond_2e

    .line 563
    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v5}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v31

    invoke-virtual {v5}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v36

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;->getAnimations()J

    move-result-wide v38

    cmp-long v5, v31, v38

    if-gtz v5, :cond_25

    cmp-long v5, v38, v36

    if-gtz v5, :cond_25

    const/4 v5, 0x1

    goto :goto_1c

    :cond_25
    const/4 v5, 0x0

    :goto_1c
    if-nez v5, :cond_26

    move-object/from16 v27, v2

    move-object/from16 v29, v7

    move-object/from16 v37, v9

    move-object/from16 v38, v10

    move/from16 v39, v12

    const/16 v9, 0x8

    goto/16 :goto_23

    .line 568
    :cond_26
    const/4 v5, 0x6

    invoke-direct {v0, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v5

    and-int/lit16 v5, v5, 0x3ff

    .line 569
    .local v5, "definitionSprite":I
    const/4 v8, 0x0

    aget-byte v11, v2, v8

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v11

    const/4 v15, 0x3

    and-int/2addr v11, v15

    .line 570
    .local v11, "definitionType":I
    const/4 v15, 0x4

    invoke-direct {v0, v2, v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v8

    and-int/lit16 v8, v8, 0x3ff

    .line 571
    .local v8, "definitionPalette":I
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getPartCount()I

    move-result v15

    move-object/from16 v27, v2

    const/4 v2, 0x0

    .end local v2    # "definition":[B
    .local v27, "definition":[B
    invoke-static {v2, v15}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v15

    move-object v2, v15

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$all$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 1955
    .local v15, "$i$f$all":I
    move-object/from16 v29, v7

    .end local v7    # "primaryPointers":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .local v29, "primaryPointers":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    instance-of v7, v2, Ljava/util/Collection;

    if-eqz v7, :cond_27

    move-object v7, v2

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_27

    move-object/from16 v37, v9

    move-object/from16 v38, v10

    move/from16 v39, v12

    const/4 v2, 0x1

    goto/16 :goto_1f

    .line 1956
    :cond_27
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1d
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v31

    if-eqz v31, :cond_2a

    move-object/from16 v31, v7

    check-cast v31, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v31 .. v31}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v31

    .local v31, "element$iv":I
    move/from16 v32, v31

    .local v32, "index":I
    const/16 v33, 0x0

    .line 572
    .local v33, "$i$a$-all-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2$loadDataMatches$1":I
    move-object/from16 v36, v2

    move/from16 v2, v32

    move-object/from16 v32, v7

    .end local v32    # "index":I
    .local v2, "index":I
    .local v36, "$this$all$iv":Ljava/lang/Iterable;
    mul-int/lit8 v7, v2, 0x4

    .line 573
    .local v7, "offset":I
    move-object/from16 v37, v9

    invoke-direct {v0, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v9

    and-int/lit16 v9, v9, 0x3ff

    .line 574
    .local v9, "paletteId":I
    move-object/from16 v38, v10

    .end local v10    # "element$iv":Ljava/util/Map$Entry;
    .local v38, "element$iv":Ljava/util/Map$Entry;
    add-int/lit8 v10, v7, 0x2

    invoke-direct {v0, v3, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v10

    and-int/lit16 v10, v10, 0x3ff

    .line 575
    .local v10, "spriteIndex":I
    move/from16 v39, v12

    .end local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    .local v39, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getPaletteIds()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    if-ne v9, v12, :cond_28

    .line 576
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getPartSpriteIndices()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    if-ne v10, v12, :cond_28

    .line 577
    add-int/lit8 v12, v7, 0x3

    aget-byte v12, v3, v12

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v12

    const/16 v22, 0x4

    and-int/lit8 v12, v12, 0x4

    if-eqz v12, :cond_28

    const/4 v2, 0x1

    goto :goto_1e

    :cond_28
    const/4 v2, 0x0

    .line 1956
    .end local v2    # "index":I
    .end local v7    # "offset":I
    .end local v9    # "paletteId":I
    .end local v10    # "spriteIndex":I
    .end local v33    # "$i$a$-all-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2$loadDataMatches$1":I
    :goto_1e
    if-nez v2, :cond_29

    const/4 v2, 0x0

    goto :goto_1f

    :cond_29
    move-object/from16 v7, v32

    move-object/from16 v2, v36

    move-object/from16 v9, v37

    move-object/from16 v10, v38

    move/from16 v12, v39

    goto :goto_1d

    .line 1957
    .end local v31    # "element$iv":I
    .end local v36    # "$this$all$iv":Ljava/lang/Iterable;
    .end local v38    # "element$iv":Ljava/util/Map$Entry;
    .end local v39    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    .local v2, "$this$all$iv":Ljava/lang/Iterable;
    .local v10, "element$iv":Ljava/util/Map$Entry;
    .restart local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    :cond_2a
    move-object/from16 v36, v2

    move-object/from16 v37, v9

    move-object/from16 v38, v10

    move/from16 v39, v12

    .end local v2    # "$this$all$iv":Ljava/lang/Iterable;
    .end local v10    # "element$iv":Ljava/util/Map$Entry;
    .end local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    .restart local v36    # "$this$all$iv":Ljava/lang/Iterable;
    .restart local v38    # "element$iv":Ljava/util/Map$Entry;
    .restart local v39    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    const/4 v2, 0x1

    .line 571
    .end local v15    # "$i$f$all":I
    .end local v36    # "$this$all$iv":Ljava/lang/Iterable;
    :goto_1f
    nop

    .line 579
    .local v2, "loadDataMatches":Z
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getId()I

    move-result v7

    const/16 v9, 0x8

    if-eq v7, v9, :cond_2c

    .line 580
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getPaletteIds()Ljava/util/List;

    move-result-object v7

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    if-ne v8, v7, :cond_2b

    goto :goto_20

    :cond_2b
    const/4 v7, 0x0

    goto :goto_21

    :cond_2c
    :goto_20
    const/4 v7, 0x1

    .line 579
    :goto_21
    nop

    .line 581
    .local v7, "definitionPaletteMatches":Z
    const/4 v10, 0x1

    if-ne v11, v10, :cond_2d

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getSpriteIndex()I

    move-result v10

    if-ne v5, v10, :cond_2d

    .line 582
    if-eqz v7, :cond_2d

    if-eqz v2, :cond_2d

    .line 583
    move-object v10, v1

    check-cast v10, Ljava/util/Map;

    invoke-interface {v10, v13, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_22

    .line 585
    :cond_2d
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticCompositeNpcs:Ljava/util/Set;

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 587
    .end local v2    # "loadDataMatches":Z
    .end local v3    # "loadData":[B
    .end local v4    # "completePointerRecords":Z
    .end local v5    # "definitionSprite":I
    .end local v7    # "definitionPaletteMatches":Z
    .end local v8    # "definitionPalette":I
    .end local v11    # "definitionType":I
    .end local v27    # "definition":[B
    .end local v29    # "primaryPointers":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    :goto_22
    goto/16 :goto_26

    .line 562
    .end local v38    # "element$iv":Ljava/util/Map$Entry;
    .end local v39    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    .local v2, "definition":[B
    .restart local v3    # "loadData":[B
    .restart local v4    # "completePointerRecords":Z
    .local v7, "primaryPointers":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .restart local v10    # "element$iv":Ljava/util/Map$Entry;
    .restart local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    :cond_2e
    move-object/from16 v27, v2

    move-object/from16 v29, v7

    move-object/from16 v37, v9

    move-object/from16 v38, v10

    move/from16 v39, v12

    const/16 v9, 0x8

    .line 565
    .end local v2    # "definition":[B
    .end local v7    # "primaryPointers":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .end local v10    # "element$iv":Ljava/util/Map$Entry;
    .end local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    .restart local v27    # "definition":[B
    .restart local v29    # "primaryPointers":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .restart local v38    # "element$iv":Ljava/util/Map$Entry;
    .restart local v39    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    :goto_23
    if-eqz v4, :cond_2f

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticCompositeNpcs:Ljava/util/Set;

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 566
    :cond_2f
    goto :goto_26

    .line 553
    .end local v3    # "loadData":[B
    .end local v26    # "metadata":Ljava/util/Map;
    .end local v27    # "definition":[B
    .end local v29    # "primaryPointers":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .end local v34    # "spritePointerAddresses":Ljava/util/Map;
    .end local v35    # "$i$f$forEach":I
    .end local v38    # "element$iv":Ljava/util/Map$Entry;
    .end local v39    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    .restart local v2    # "definition":[B
    .local v4, "spritePointerAddresses":Ljava/util/Map;
    .local v5, "metadata":Ljava/util/Map;
    .local v8, "$i$f$forEach":I
    .restart local v10    # "element$iv":Ljava/util/Map$Entry;
    .restart local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    :cond_30
    move-object/from16 v27, v2

    move-object/from16 v34, v4

    move-object/from16 v26, v5

    move/from16 v35, v8

    move-object/from16 v37, v9

    move-object/from16 v38, v10

    move/from16 v39, v12

    const/16 v9, 0x8

    .end local v2    # "definition":[B
    .end local v4    # "spritePointerAddresses":Ljava/util/Map;
    .end local v5    # "metadata":Ljava/util/Map;
    .end local v8    # "$i$f$forEach":I
    .end local v10    # "element$iv":Ljava/util/Map$Entry;
    .end local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    .restart local v26    # "metadata":Ljava/util/Map;
    .restart local v27    # "definition":[B
    .restart local v34    # "spritePointerAddresses":Ljava/util/Map;
    .restart local v35    # "$i$f$forEach":I
    .restart local v38    # "element$iv":Ljava/util/Map$Entry;
    .restart local v39    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    goto :goto_24

    .line 554
    .end local v26    # "metadata":Ljava/util/Map;
    .end local v27    # "definition":[B
    .end local v30    # "$this$forEach$iv":Ljava/util/Map;
    .end local v34    # "spritePointerAddresses":Ljava/util/Map;
    .end local v35    # "$i$f$forEach":I
    .end local v38    # "element$iv":Ljava/util/Map$Entry;
    .end local v39    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    .restart local v2    # "definition":[B
    .restart local v4    # "spritePointerAddresses":Ljava/util/Map;
    .restart local v5    # "metadata":Ljava/util/Map;
    .local v7, "$this$forEach$iv":Ljava/util/Map;
    .restart local v8    # "$i$f$forEach":I
    .restart local v10    # "element$iv":Ljava/util/Map$Entry;
    .restart local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    :cond_31
    move-object/from16 v27, v2

    move-object/from16 v34, v4

    move-object/from16 v26, v5

    move-object/from16 v30, v7

    move/from16 v35, v8

    move-object/from16 v37, v9

    move-object/from16 v38, v10

    move/from16 v39, v12

    const/16 v9, 0x8

    .line 555
    .end local v2    # "definition":[B
    .end local v4    # "spritePointerAddresses":Ljava/util/Map;
    .end local v5    # "metadata":Ljava/util/Map;
    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .end local v8    # "$i$f$forEach":I
    .end local v10    # "element$iv":Ljava/util/Map$Entry;
    .end local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    .restart local v26    # "metadata":Ljava/util/Map;
    .restart local v27    # "definition":[B
    .restart local v30    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v34    # "spritePointerAddresses":Ljava/util/Map;
    .restart local v35    # "$i$f$forEach":I
    .restart local v38    # "element$iv":Ljava/util/Map$Entry;
    .restart local v39    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    :goto_24
    goto :goto_26

    .line 550
    .end local v26    # "metadata":Ljava/util/Map;
    .end local v27    # "definition":[B
    .end local v30    # "$this$forEach$iv":Ljava/util/Map;
    .end local v34    # "spritePointerAddresses":Ljava/util/Map;
    .end local v35    # "$i$f$forEach":I
    .end local v38    # "element$iv":Ljava/util/Map$Entry;
    .end local v39    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    .restart local v4    # "spritePointerAddresses":Ljava/util/Map;
    .restart local v5    # "metadata":Ljava/util/Map;
    .restart local v7    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v8    # "$i$f$forEach":I
    .restart local v10    # "element$iv":Ljava/util/Map$Entry;
    .restart local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    :cond_32
    move-object/from16 v34, v4

    move-object/from16 v26, v5

    move-object/from16 v30, v7

    move/from16 v35, v8

    move-object/from16 v37, v9

    move-object/from16 v38, v10

    move/from16 v39, v12

    const/16 v9, 0x8

    .end local v4    # "spritePointerAddresses":Ljava/util/Map;
    .end local v5    # "metadata":Ljava/util/Map;
    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .end local v8    # "$i$f$forEach":I
    .end local v10    # "element$iv":Ljava/util/Map$Entry;
    .end local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    .restart local v26    # "metadata":Ljava/util/Map;
    .restart local v30    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v34    # "spritePointerAddresses":Ljava/util/Map;
    .restart local v35    # "$i$f$forEach":I
    .restart local v38    # "element$iv":Ljava/util/Map$Entry;
    .restart local v39    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    goto :goto_25

    .line 551
    .end local v25    # "recipes":Ljava/util/Map;
    .end local v26    # "metadata":Ljava/util/Map;
    .end local v28    # "definitionAddresses":Ljava/util/Map;
    .end local v30    # "$this$forEach$iv":Ljava/util/Map;
    .end local v34    # "spritePointerAddresses":Ljava/util/Map;
    .end local v35    # "$i$f$forEach":I
    .end local v38    # "element$iv":Ljava/util/Map$Entry;
    .end local v39    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    .local v2, "recipes":Ljava/util/Map;
    .local v3, "definitionAddresses":Ljava/util/Map;
    .restart local v4    # "spritePointerAddresses":Ljava/util/Map;
    .restart local v5    # "metadata":Ljava/util/Map;
    .restart local v7    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v8    # "$i$f$forEach":I
    .restart local v10    # "element$iv":Ljava/util/Map$Entry;
    .restart local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    :cond_33
    move-object/from16 v25, v2

    move-object/from16 v28, v3

    move-object/from16 v34, v4

    move-object/from16 v26, v5

    move-object/from16 v30, v7

    move/from16 v35, v8

    move-object/from16 v37, v9

    move-object/from16 v38, v10

    move/from16 v39, v12

    const/16 v9, 0x8

    .line 552
    .end local v2    # "recipes":Ljava/util/Map;
    .end local v3    # "definitionAddresses":Ljava/util/Map;
    .end local v4    # "spritePointerAddresses":Ljava/util/Map;
    .end local v5    # "metadata":Ljava/util/Map;
    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .end local v8    # "$i$f$forEach":I
    .end local v10    # "element$iv":Ljava/util/Map$Entry;
    .end local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    .restart local v25    # "recipes":Ljava/util/Map;
    .restart local v26    # "metadata":Ljava/util/Map;
    .restart local v28    # "definitionAddresses":Ljava/util/Map;
    .restart local v30    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v34    # "spritePointerAddresses":Ljava/util/Map;
    .restart local v35    # "$i$f$forEach":I
    .restart local v38    # "element$iv":Ljava/util/Map$Entry;
    .restart local v39    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    :goto_25
    nop

    .line 1948
    .end local v13    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v14    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v39    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$2":I
    :goto_26
    move-object/from16 v2, v25

    move-object/from16 v5, v26

    move-object/from16 v3, v28

    move-object/from16 v7, v30

    move-object/from16 v4, v34

    move/from16 v8, v35

    move-object/from16 v9, v37

    .end local v38    # "element$iv":Ljava/util/Map$Entry;
    goto/16 :goto_11

    .line 1958
    .end local v25    # "recipes":Ljava/util/Map;
    .end local v26    # "metadata":Ljava/util/Map;
    .end local v28    # "definitionAddresses":Ljava/util/Map;
    .end local v30    # "$this$forEach$iv":Ljava/util/Map;
    .end local v34    # "spritePointerAddresses":Ljava/util/Map;
    .end local v35    # "$i$f$forEach":I
    .restart local v2    # "recipes":Ljava/util/Map;
    .restart local v3    # "definitionAddresses":Ljava/util/Map;
    .restart local v4    # "spritePointerAddresses":Ljava/util/Map;
    .restart local v5    # "metadata":Ljava/util/Map;
    .restart local v7    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v8    # "$i$f$forEach":I
    :cond_34
    move-object/from16 v25, v2

    move-object/from16 v28, v3

    move-object/from16 v34, v4

    move-object/from16 v26, v5

    move-object/from16 v30, v7

    move/from16 v35, v8

    .line 588
    .end local v2    # "recipes":Ljava/util/Map;
    .end local v3    # "definitionAddresses":Ljava/util/Map;
    .end local v4    # "spritePointerAddresses":Ljava/util/Map;
    .end local v5    # "metadata":Ljava/util/Map;
    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .end local v8    # "$i$f$forEach":I
    .restart local v25    # "recipes":Ljava/util/Map;
    .restart local v26    # "metadata":Ljava/util/Map;
    .restart local v28    # "definitionAddresses":Ljava/util/Map;
    .restart local v34    # "spritePointerAddresses":Ljava/util/Map;
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_35

    return-void

    .line 590
    :cond_35
    move-object v2, v1

    check-cast v2, Ljava/util/Map;

    .local v2, "$this$mapValues$iv":Ljava/util/Map;
    const/4 v3, 0x0

    .line 1959
    .local v3, "$i$f$mapValues":I
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v5

    invoke-static {v5}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v4, Ljava/util/Map;

    .local v4, "destination$iv$iv":Ljava/util/Map;
    move-object v5, v2

    .local v5, "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    const/4 v7, 0x0

    .line 1960
    .local v7, "$i$f$mapValuesTo":I
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$associateByTo$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 1961
    .local v9, "$i$f$associateByTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_27
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_36

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 1962
    .local v11, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v14, v11

    check-cast v14, Ljava/util/Map$Entry;

    .local v14, "it$iv$iv":Ljava/util/Map$Entry;
    const/4 v15, 0x0

    .line 1960
    .local v15, "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1$iv$iv":I
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    .line 1962
    .end local v14    # "it$iv$iv":Ljava/util/Map$Entry;
    .end local v15    # "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1$iv$iv":I
    move-object v15, v11

    check-cast v15, Ljava/util/Map$Entry;

    const/16 v23, 0x0

    .line 590
    .local v23, "$i$a$-mapValues-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$animationPointerAddresses$1":I
    invoke-interface {v15}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;

    .line 591
    .local v15, "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    move-object v12, v6

    check-cast v12, Ljava/util/Map;

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getSpriteIndex()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v12, v13}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;->getAnimations()J

    move-result-wide v12

    move-object/from16 v31, v2

    .end local v2    # "$this$mapValues$iv":Ljava/util/Map;
    .local v31, "$this$mapValues$iv":Ljava/util/Map;
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getAnimationIndex()I

    move-result v2

    move/from16 v32, v3

    .end local v3    # "$i$f$mapValues":I
    .local v32, "$i$f$mapValues":I
    int-to-long v2, v2

    const-wide/16 v29, 0x4

    mul-long v2, v2, v29

    add-long/2addr v12, v2

    .end local v15    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v23    # "$i$a$-mapValues-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$animationPointerAddresses$1":I
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 1962
    invoke-interface {v4, v14, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, v31

    move/from16 v3, v32

    goto :goto_27

    .line 1964
    .end local v11    # "element$iv$iv$iv":Ljava/lang/Object;
    .end local v31    # "$this$mapValues$iv":Ljava/util/Map;
    .end local v32    # "$i$f$mapValues":I
    .restart local v2    # "$this$mapValues$iv":Ljava/util/Map;
    .restart local v3    # "$i$f$mapValues":I
    :cond_36
    move-object/from16 v31, v2

    move/from16 v32, v3

    .line 1960
    .end local v2    # "$this$mapValues$iv":Ljava/util/Map;
    .end local v3    # "$i$f$mapValues":I
    .end local v8    # "$this$associateByTo$iv$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$associateByTo":I
    .restart local v31    # "$this$mapValues$iv":Ljava/util/Map;
    .restart local v32    # "$i$f$mapValues":I
    nop

    .line 1959
    .end local v4    # "destination$iv$iv":Ljava/util/Map;
    .end local v5    # "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    .end local v7    # "$i$f$mapValuesTo":I
    nop

    .line 590
    .end local v31    # "$this$mapValues$iv":Ljava/util/Map;
    .end local v32    # "$i$f$mapValues":I
    move-object v2, v4

    .line 593
    .local v2, "animationPointerAddresses":Ljava/util/Map;
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 594
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1965
    .local v4, "$i$f$map":I
    new-instance v5, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v3, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v5, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v3

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 1966
    .local v9, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_28
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_37

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 1967
    .local v11, "item$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    .local v12, "it":J
    const/4 v14, 0x0

    .line 594
    .local v14, "$i$a$-map-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$animationPointerReplies$1":I
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    move-object/from16 v23, v3

    const/16 v22, 0x4

    .end local v3    # "$this$map$iv":Ljava/lang/Iterable;
    .local v23, "$this$map$iv":Ljava/lang/Iterable;
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v15, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .line 1967
    .end local v12    # "it":J
    .end local v14    # "$i$a$-map-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$animationPointerReplies$1":I
    invoke-interface {v5, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v3, v23

    goto :goto_28

    .line 1968
    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    .end local v23    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v3    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_37
    move-object/from16 v23, v3

    .end local v3    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    .restart local v23    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v8, v5

    check-cast v8, Ljava/util/List;

    .line 1965
    nop

    .line 593
    .end local v4    # "$i$f$map":I
    .end local v23    # "$this$map$iv":Ljava/lang/Iterable;
    const/4 v11, 0x2

    const/4 v12, 0x0

    const-wide/16 v9, 0x0

    invoke-static/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    .line 596
    .local v3, "animationPointerReplies":Ljava/util/Map;
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 597
    .local v4, "animationAddresses":Ljava/util/LinkedHashMap;
    move-object v5, v2

    .local v5, "$this$forEach$iv":Ljava/util/Map;
    const/4 v7, 0x0

    .line 1969
    .local v7, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_29
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3e

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .local v9, "element$iv":Ljava/util/Map$Entry;
    const/4 v10, 0x0

    .line 597
    .local v10, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$3":I
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v11, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    .line 598
    .local v12, "address":J
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v3, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [B

    if-eqz v14, :cond_3d

    move-object v15, v14

    .line 1694
    .local v15, "it":[B
    const/16 v23, 0x0

    .line 598
    .local v23, "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$3$bytes$1":I
    move-object/from16 v31, v2

    .end local v2    # "animationPointerAddresses":Ljava/util/Map;
    .local v31, "animationPointerAddresses":Ljava/util/Map;
    array-length v2, v15

    move-object/from16 v32, v3

    const/4 v3, 0x4

    .end local v3    # "animationPointerReplies":Ljava/util/Map;
    .local v32, "animationPointerReplies":Ljava/util/Map;
    if-lt v2, v3, :cond_38

    const/4 v2, 0x1

    goto :goto_2a

    :cond_38
    const/4 v2, 0x0

    .end local v15    # "it":[B
    .end local v23    # "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$3$bytes$1":I
    :goto_2a
    if-eqz v2, :cond_39

    goto :goto_2b

    :cond_39
    const/4 v14, 0x0

    :goto_2b
    if-nez v14, :cond_3a

    goto :goto_2e

    :cond_3a
    move-object v2, v14

    .line 600
    .local v2, "bytes":[B
    const/4 v3, 0x0

    invoke-direct {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u32([BI)J

    move-result-wide v14

    .line 601
    .local v14, "animation":J
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v3}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v35

    invoke-virtual {v3}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v37

    cmp-long v3, v14, v37

    if-gtz v3, :cond_3b

    cmp-long v3, v35, v14

    if-gtz v3, :cond_3b

    const/4 v3, 0x1

    goto :goto_2c

    :cond_3b
    const/4 v3, 0x0

    :goto_2c
    if-eqz v3, :cond_3c

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    move-object/from16 v23, v2

    .end local v2    # "bytes":[B
    .local v23, "bytes":[B
    move-object v2, v4

    check-cast v2, Ljava/util/Map;

    invoke-interface {v2, v11, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2d

    .line 602
    .end local v23    # "bytes":[B
    .restart local v2    # "bytes":[B
    :cond_3c
    move-object/from16 v23, v2

    .end local v2    # "bytes":[B
    .restart local v23    # "bytes":[B
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticCompositeNpcs:Ljava/util/Set;

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 603
    .end local v14    # "animation":J
    .end local v23    # "bytes":[B
    :goto_2d
    goto :goto_2f

    .line 598
    .end local v31    # "animationPointerAddresses":Ljava/util/Map;
    .end local v32    # "animationPointerReplies":Ljava/util/Map;
    .local v2, "animationPointerAddresses":Ljava/util/Map;
    .restart local v3    # "animationPointerReplies":Ljava/util/Map;
    :cond_3d
    move-object/from16 v31, v2

    move-object/from16 v32, v3

    .line 599
    .end local v2    # "animationPointerAddresses":Ljava/util/Map;
    .end local v3    # "animationPointerReplies":Ljava/util/Map;
    .restart local v31    # "animationPointerAddresses":Ljava/util/Map;
    .restart local v32    # "animationPointerReplies":Ljava/util/Map;
    :goto_2e
    nop

    .line 1969
    .end local v10    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$3":I
    .end local v11    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v12    # "address":J
    :goto_2f
    move-object/from16 v2, v31

    move-object/from16 v3, v32

    .end local v9    # "element$iv":Ljava/util/Map$Entry;
    goto :goto_29

    .line 1970
    .end local v31    # "animationPointerAddresses":Ljava/util/Map;
    .end local v32    # "animationPointerReplies":Ljava/util/Map;
    .restart local v2    # "animationPointerAddresses":Ljava/util/Map;
    .restart local v3    # "animationPointerReplies":Ljava/util/Map;
    :cond_3e
    move-object/from16 v31, v2

    move-object/from16 v32, v3

    .line 604
    .end local v2    # "animationPointerAddresses":Ljava/util/Map;
    .end local v3    # "animationPointerReplies":Ljava/util/Map;
    .end local v5    # "$this$forEach$iv":Ljava/util/Map;
    .end local v7    # "$i$f$forEach":I
    .restart local v31    # "animationPointerAddresses":Ljava/util/Map;
    .restart local v32    # "animationPointerReplies":Ljava/util/Map;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 605
    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v3

    const-string v5, "<get-values>(...)"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1971
    .local v5, "$i$f$map":I
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v3, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v3

    .restart local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 1972
    .local v9, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_30
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3f

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 1973
    .local v11, "item$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/lang/Long;

    .local v12, "it":Ljava/lang/Long;
    const/4 v13, 0x0

    .line 605
    .local v13, "$i$a$-map-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$animationReplies$1":I
    const/4 v14, 0x4

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v12, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    .line 1973
    .end local v12    # "it":Ljava/lang/Long;
    .end local v13    # "$i$a$-map-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$animationReplies$1":I
    invoke-interface {v7, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_30

    .line 1974
    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    :cond_3f
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    move-object/from16 v36, v7

    check-cast v36, Ljava/util/List;

    .line 1971
    nop

    .line 604
    .end local v3    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$map":I
    const/16 v39, 0x2

    const/16 v40, 0x0

    const-wide/16 v37, 0x0

    move-object/from16 v35, v2

    invoke-static/range {v35 .. v40}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    .line 607
    .local v2, "animationReplies":Ljava/util/Map;
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 608
    .local v3, "frameIndices":Ljava/util/LinkedHashMap;
    move-object v5, v4

    check-cast v5, Ljava/util/Map;

    .local v5, "$this$forEach$iv":Ljava/util/Map;
    const/4 v7, 0x0

    .line 1975
    .local v7, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_31
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4b

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .local v9, "element$iv":Ljava/util/Map$Entry;
    const/4 v11, 0x0

    .line 608
    .local v11, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$4":I
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v12, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->longValue()J

    move-result-wide v13

    .line 609
    .local v13, "address":J
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-interface {v2, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [B

    .line 610
    if-eqz v15, :cond_4a

    .line 609
    nop

    .line 610
    move-object/from16 v23, v15

    .line 1694
    .local v23, "it":[B
    const/16 v33, 0x0

    .line 610
    .local v33, "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$4$frame$1":I
    move-object/from16 v10, v23

    move-object/from16 v23, v5

    .end local v5    # "$this$forEach$iv":Ljava/util/Map;
    .local v10, "it":[B
    .local v23, "$this$forEach$iv":Ljava/util/Map;
    array-length v5, v10

    move/from16 v36, v7

    const/4 v7, 0x4

    .end local v7    # "$i$f$forEach":I
    .local v36, "$i$f$forEach":I
    if-lt v5, v7, :cond_40

    const/4 v5, 0x1

    goto :goto_32

    :cond_40
    const/4 v5, 0x0

    .end local v10    # "it":[B
    .end local v33    # "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$4$frame$1":I
    :goto_32
    if-eqz v5, :cond_41

    goto :goto_33

    :cond_41
    const/4 v15, 0x0

    .line 609
    :goto_33
    if-eqz v15, :cond_49

    move-object v5, v15

    .line 612
    .local v5, "frame":[B
    invoke-direct {v0, v12, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticCompositeFrames(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;[B)Ljava/util/List;

    move-result-object v7

    .line 613
    .local v7, "indices":Ljava/util/List;
    if-eqz v7, :cond_47

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v10

    const/4 v15, 0x2

    if-lt v10, v15, :cond_47

    move-object v10, v7

    check-cast v10, Ljava/lang/Iterable;

    .local v10, "$this$all$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 1976
    .local v15, "$i$f$all":I
    move-object/from16 v33, v5

    .end local v5    # "frame":[B
    .local v33, "frame":[B
    instance-of v5, v10, Ljava/util/Collection;

    if-eqz v5, :cond_42

    move-object v5, v10

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_42

    move-object/from16 v39, v8

    const/4 v5, 0x1

    goto :goto_36

    .line 1977
    :cond_42
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_34
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v35

    if-eqz v35, :cond_46

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v35

    .local v35, "element$iv":Ljava/lang/Object;
    move-object/from16 v37, v35

    check-cast v37, Ljava/lang/Number;

    move-object/from16 v38, v5

    invoke-virtual/range {v37 .. v37}, Ljava/lang/Number;->intValue()I

    move-result v5

    .local v5, "it":I
    const/16 v37, 0x0

    .line 613
    .local v37, "$i$a$-all-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$4$1":I
    if-ltz v5, :cond_43

    move-object/from16 v39, v8

    const/16 v8, 0xff

    if-ge v5, v8, :cond_44

    const/4 v5, 0x1

    goto :goto_35

    :cond_43
    move-object/from16 v39, v8

    :cond_44
    const/4 v5, 0x0

    .line 1977
    .end local v5    # "it":I
    .end local v37    # "$i$a$-all-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$4$1":I
    :goto_35
    if-nez v5, :cond_45

    const/4 v5, 0x0

    goto :goto_36

    :cond_45
    move-object/from16 v5, v38

    move-object/from16 v8, v39

    goto :goto_34

    .line 1978
    .end local v35    # "element$iv":Ljava/lang/Object;
    :cond_46
    move-object/from16 v39, v8

    const/4 v5, 0x1

    .line 613
    .end local v10    # "$this$all$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$all":I
    :goto_36
    if-eqz v5, :cond_48

    .line 614
    move-object v5, v3

    check-cast v5, Ljava/util/Map;

    invoke-interface {v5, v12, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_37

    .line 613
    .end local v33    # "frame":[B
    .local v5, "frame":[B
    :cond_47
    move-object/from16 v33, v5

    move-object/from16 v39, v8

    .line 616
    .end local v5    # "frame":[B
    .restart local v33    # "frame":[B
    :cond_48
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticCompositeNpcs:Ljava/util/Set;

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 618
    .end local v7    # "indices":Ljava/util/List;
    .end local v33    # "frame":[B
    :goto_37
    goto :goto_39

    .line 609
    :cond_49
    move-object/from16 v39, v8

    goto :goto_38

    .line 610
    .end local v23    # "$this$forEach$iv":Ljava/util/Map;
    .end local v36    # "$i$f$forEach":I
    .local v5, "$this$forEach$iv":Ljava/util/Map;
    .local v7, "$i$f$forEach":I
    :cond_4a
    move-object/from16 v23, v5

    move/from16 v36, v7

    move-object/from16 v39, v8

    .line 611
    .end local v5    # "$this$forEach$iv":Ljava/util/Map;
    .end local v7    # "$i$f$forEach":I
    .restart local v23    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v36    # "$i$f$forEach":I
    :goto_38
    nop

    .line 1975
    .end local v11    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$4":I
    .end local v12    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v13    # "address":J
    :goto_39
    move-object/from16 v5, v23

    move/from16 v7, v36

    move-object/from16 v8, v39

    .end local v9    # "element$iv":Ljava/util/Map$Entry;
    goto/16 :goto_31

    .line 1979
    .end local v23    # "$this$forEach$iv":Ljava/util/Map;
    .end local v36    # "$i$f$forEach":I
    .restart local v5    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v7    # "$i$f$forEach":I
    :cond_4b
    move-object/from16 v23, v5

    move/from16 v36, v7

    .line 619
    .end local v5    # "$this$forEach$iv":Ljava/util/Map;
    .end local v7    # "$i$f$forEach":I
    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4c

    return-void

    .line 621
    :cond_4c
    move-object v5, v3

    check-cast v5, Ljava/util/Map;

    .local v5, "$this$flatMap$iv":Ljava/util/Map;
    const/4 v7, 0x0

    .line 1980
    .local v7, "$i$f$flatMap":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v5

    .local v9, "$this$flatMapTo$iv$iv":Ljava/util/Map;
    const/4 v10, 0x0

    .line 1981
    .local v10, "$i$f$flatMapTo":I
    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_3a
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_4f

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    .line 1982
    .local v12, "element$iv$iv":Ljava/util/Map$Entry;
    const/4 v13, 0x0

    .line 621
    .local v13, "$i$a$-flatMap-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$frameAddresses$1":I
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v14, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/List;

    .line 622
    .local v15, "indices":Ljava/util/List;
    move-object/from16 v23, v5

    .end local v5    # "$this$flatMap$iv":Ljava/util/Map;
    .local v23, "$this$flatMap$iv":Ljava/util/Map;
    move-object v5, v1

    check-cast v5, Ljava/util/Map;

    invoke-static {v5, v14}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;

    .line 623
    .local v5, "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    move/from16 v33, v7

    .end local v7    # "$i$f$flatMap":I
    .local v33, "$i$f$flatMap":I
    move-object v7, v15

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$mapIndexed$iv":Ljava/lang/Iterable;
    const/16 v36, 0x0

    .line 1983
    .local v36, "$i$f$mapIndexed":I
    move-object/from16 v37, v9

    .end local v9    # "$this$flatMapTo$iv$iv":Ljava/util/Map;
    .local v37, "$this$flatMapTo$iv$iv":Ljava/util/Map;
    new-instance v9, Ljava/util/ArrayList;

    move/from16 v38, v10

    move-object/from16 v39, v11

    const/16 v10, 0xa

    .end local v10    # "$i$f$flatMapTo":I
    .local v38, "$i$f$flatMapTo":I
    invoke-static {v7, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v9, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v9, Ljava/util/Collection;

    .local v9, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v7

    .local v10, "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 1984
    .local v11, "$i$f$mapIndexedTo":I
    const/16 v40, 0x0

    .line 1985
    .local v40, "index$iv$iv":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v41

    :goto_3b
    invoke-interface/range {v41 .. v41}, Ljava/util/Iterator;->hasNext()Z

    move-result v42

    if-eqz v42, :cond_4e

    invoke-interface/range {v41 .. v41}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v42

    .line 1986
    .local v42, "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v43, v40, 0x1

    .end local v40    # "index$iv$iv":I
    .local v43, "index$iv$iv":I
    if-gez v40, :cond_4d

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_4d
    move-object/from16 v44, v42

    check-cast v44, Ljava/lang/Number;

    move-object/from16 v45, v7

    .end local v7    # "$this$mapIndexed$iv":Ljava/lang/Iterable;
    .local v45, "$this$mapIndexed$iv":Ljava/lang/Iterable;
    invoke-virtual/range {v44 .. v44}, Ljava/lang/Number;->intValue()I

    move-result v7

    .local v7, "frameIndex":I
    .local v40, "index":I
    const/16 v44, 0x0

    .line 624
    .local v44, "$i$a$-mapIndexed-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$frameAddresses$1$1":I
    move-object/from16 v46, v10

    .end local v10    # "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    .local v46, "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getPartSpriteIndices()Ljava/util/List;

    move-result-object v10

    move-object/from16 v47, v5

    move/from16 v5, v40

    .end local v40    # "index":I
    .local v5, "index":I
    .local v47, "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    invoke-interface {v10, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    .line 625
    .local v10, "spriteIndex":I
    nop

    .end local v5    # "index":I
    .restart local v40    # "index":I
    move-object v5, v6

    check-cast v5, Ljava/util/Map;

    move/from16 v48, v11

    .end local v11    # "$i$f$mapIndexedTo":I
    .local v48, "$i$f$mapIndexedTo":I
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v5, v11}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;

    .line 626
    .local v5, "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    invoke-direct {v11, v10, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;-><init>(II)V

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;->getFrames()J

    move-result-wide v49

    move-object/from16 v51, v5

    .end local v5    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .local v51, "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    mul-int/lit8 v5, v7, 0x4

    move-object/from16 v52, v12

    move/from16 v53, v13

    .end local v12    # "element$iv$iv":Ljava/util/Map$Entry;
    .end local v13    # "$i$a$-flatMap-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$frameAddresses$1":I
    .local v52, "element$iv$iv":Ljava/util/Map$Entry;
    .local v53, "$i$a$-flatMap-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$frameAddresses$1":I
    int-to-long v12, v5

    add-long v49, v49, v12

    invoke-static/range {v49 .. v50}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v11, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    .line 1986
    .end local v7    # "frameIndex":I
    .end local v10    # "spriteIndex":I
    .end local v40    # "index":I
    .end local v44    # "$i$a$-mapIndexed-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$frameAddresses$1$1":I
    .end local v51    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    invoke-interface {v9, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move/from16 v40, v43

    move-object/from16 v7, v45

    move-object/from16 v10, v46

    move-object/from16 v5, v47

    move/from16 v11, v48

    move-object/from16 v12, v52

    move/from16 v13, v53

    goto :goto_3b

    .line 1987
    .end local v42    # "item$iv$iv":Ljava/lang/Object;
    .end local v43    # "index$iv$iv":I
    .end local v45    # "$this$mapIndexed$iv":Ljava/lang/Iterable;
    .end local v46    # "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    .end local v47    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v48    # "$i$f$mapIndexedTo":I
    .end local v52    # "element$iv$iv":Ljava/util/Map$Entry;
    .end local v53    # "$i$a$-flatMap-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$frameAddresses$1":I
    .local v5, "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .local v7, "$this$mapIndexed$iv":Ljava/lang/Iterable;
    .local v10, "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    .restart local v11    # "$i$f$mapIndexedTo":I
    .restart local v12    # "element$iv$iv":Ljava/util/Map$Entry;
    .restart local v13    # "$i$a$-flatMap-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$frameAddresses$1":I
    .local v40, "index$iv$iv":I
    :cond_4e
    move-object/from16 v47, v5

    move-object/from16 v45, v7

    move-object/from16 v46, v10

    move/from16 v48, v11

    move-object/from16 v52, v12

    move/from16 v53, v13

    .end local v5    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v7    # "$this$mapIndexed$iv":Ljava/lang/Iterable;
    .end local v9    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$mapIndexedTo":I
    .end local v12    # "element$iv$iv":Ljava/util/Map$Entry;
    .end local v13    # "$i$a$-flatMap-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$frameAddresses$1":I
    .end local v40    # "index$iv$iv":I
    .restart local v45    # "$this$mapIndexed$iv":Ljava/lang/Iterable;
    .restart local v47    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .restart local v52    # "element$iv$iv":Ljava/util/Map$Entry;
    .restart local v53    # "$i$a$-flatMap-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$frameAddresses$1":I
    move-object v5, v9

    check-cast v5, Ljava/util/List;

    .line 1983
    nop

    .end local v36    # "$i$f$mapIndexed":I
    .end local v45    # "$this$mapIndexed$iv":Ljava/lang/Iterable;
    .end local v47    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    check-cast v5, Ljava/lang/Iterable;

    .line 627
    nop

    .line 1982
    .end local v14    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v15    # "indices":Ljava/util/List;
    .end local v53    # "$i$a$-flatMap-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$frameAddresses$1":I
    nop

    .line 1988
    .local v5, "list$iv$iv":Ljava/lang/Iterable;
    invoke-static {v8, v5}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    move-object/from16 v5, v23

    move/from16 v7, v33

    move-object/from16 v9, v37

    move/from16 v10, v38

    move-object/from16 v11, v39

    goto/16 :goto_3a

    .line 1990
    .end local v23    # "$this$flatMap$iv":Ljava/util/Map;
    .end local v33    # "$i$f$flatMap":I
    .end local v37    # "$this$flatMapTo$iv$iv":Ljava/util/Map;
    .end local v38    # "$i$f$flatMapTo":I
    .end local v52    # "element$iv$iv":Ljava/util/Map$Entry;
    .local v5, "$this$flatMap$iv":Ljava/util/Map;
    .local v7, "$i$f$flatMap":I
    .local v9, "$this$flatMapTo$iv$iv":Ljava/util/Map;
    .local v10, "$i$f$flatMapTo":I
    :cond_4f
    move-object/from16 v23, v5

    move/from16 v33, v7

    move-object/from16 v37, v9

    move/from16 v38, v10

    .end local v5    # "$this$flatMap$iv":Ljava/util/Map;
    .end local v7    # "$i$f$flatMap":I
    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$flatMapTo$iv$iv":Ljava/util/Map;
    .end local v10    # "$i$f$flatMapTo":I
    .restart local v23    # "$this$flatMap$iv":Ljava/util/Map;
    .restart local v33    # "$i$f$flatMap":I
    move-object v5, v8

    check-cast v5, Ljava/util/List;

    .line 1980
    nop

    .end local v23    # "$this$flatMap$iv":Ljava/util/Map;
    .end local v33    # "$i$f$flatMap":I
    check-cast v5, Ljava/lang/Iterable;

    .line 628
    invoke-static {v5}, Lkotlin/collections/MapsKt;->toMap(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v5

    .line 621
    nop

    .line 629
    .local v5, "frameAddresses":Ljava/util/Map;
    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v7

    const-string v8, "<get-keys>(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$flatMap$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 1991
    .local v9, "$i$f$flatMap":I
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/Collection;

    .local v10, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v7

    .local v11, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 1992
    .local v12, "$i$f$flatMapTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_3c
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_53

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 1993
    .local v14, "element$iv$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v15, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    const/16 v23, 0x0

    .line 630
    .local v23, "$i$a$-flatMap-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$romPaletteIds$1":I
    move-object/from16 v33, v7

    .end local v7    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .local v33, "$this$flatMap$iv":Ljava/lang/Iterable;
    move-object v7, v1

    check-cast v7, Ljava/util/Map;

    invoke-static {v7, v15}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;

    .line 631
    .local v7, "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getPaletteIds()Ljava/util/List;

    move-result-object v36

    check-cast v36, Ljava/lang/Iterable;

    .local v36, "$this$filterIndexed$iv":Ljava/lang/Iterable;
    const/16 v37, 0x0

    .line 1994
    .local v37, "$i$f$filterIndexed":I
    new-instance v38, Ljava/util/ArrayList;

    invoke-direct/range {v38 .. v38}, Ljava/util/ArrayList;-><init>()V

    check-cast v38, Ljava/util/Collection;

    .local v38, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v39, v36

    .local v39, "$this$filterIndexedTo$iv$iv":Ljava/lang/Iterable;
    move-object/from16 v40, v38

    .end local v38    # "destination$iv$iv":Ljava/util/Collection;
    .local v40, "destination$iv$iv":Ljava/util/Collection;
    const/16 v38, 0x0

    .line 1995
    .local v38, "$i$f$filterIndexedTo":I
    move-object/from16 v41, v39

    .local v41, "$this$forEachIndexed$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v42, 0x0

    .line 1996
    .local v42, "$i$f$forEachIndexed":I
    const/16 v43, 0x0

    .line 1997
    .local v43, "index$iv$iv$iv":I
    invoke-interface/range {v41 .. v41}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v44

    :goto_3d
    invoke-interface/range {v44 .. v44}, Ljava/util/Iterator;->hasNext()Z

    move-result v45

    if-eqz v45, :cond_52

    invoke-interface/range {v44 .. v44}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v45

    .local v45, "item$iv$iv$iv":Ljava/lang/Object;
    add-int/lit8 v46, v43, 0x1

    .end local v43    # "index$iv$iv$iv":I
    .local v46, "index$iv$iv$iv":I
    if-gez v43, :cond_50

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    .local v43, "index$iv$iv":I
    :cond_50
    move-object/from16 v47, v45

    .local v47, "element$iv$iv":Ljava/lang/Object;
    const/16 v48, 0x0

    .line 1998
    .local v48, "$i$a$-forEachIndexed-CollectionsKt___CollectionsKt$filterIndexedTo$1$iv$iv":I
    move/from16 v49, v9

    move-object/from16 v9, v47

    .end local v47    # "element$iv$iv":Ljava/lang/Object;
    .local v9, "element$iv$iv":Ljava/lang/Object;
    .local v49, "$i$f$flatMap":I
    move-object/from16 v47, v9

    check-cast v47, Ljava/lang/Number;

    invoke-virtual/range {v47 .. v47}, Ljava/lang/Number;->intValue()I

    move/from16 v47, v43

    .local v47, "index":I
    const/16 v50, 0x0

    .line 631
    .local v50, "$i$a$-filterIndexed-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$romPaletteIds$1$1":I
    move-object/from16 v51, v11

    .end local v11    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .local v51, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    invoke-static/range {v47 .. v47}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    move/from16 v52, v12

    .end local v12    # "$i$f$flatMapTo":I
    .local v52, "$i$f$flatMapTo":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getLivePaletteBanks()Ljava/util/Map;

    move-result-object v12

    invoke-interface {v12, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    .line 1998
    .end local v47    # "index":I
    .end local v50    # "$i$a$-filterIndexed-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$romPaletteIds$1$1":I
    if-nez v11, :cond_51

    move-object/from16 v11, v40

    .end local v40    # "destination$iv$iv":Ljava/util/Collection;
    .local v11, "destination$iv$iv":Ljava/util/Collection;
    invoke-interface {v11, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v40    # "destination$iv$iv":Ljava/util/Collection;
    :cond_51
    move-object/from16 v11, v40

    .line 1999
    .end local v40    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v11    # "destination$iv$iv":Ljava/util/Collection;
    :goto_3e
    nop

    .line 1997
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    .end local v43    # "index$iv$iv":I
    .end local v48    # "$i$a$-forEachIndexed-CollectionsKt___CollectionsKt$filterIndexedTo$1$iv$iv":I
    move-object/from16 v40, v11

    move/from16 v43, v46

    move/from16 v9, v49

    move-object/from16 v11, v51

    move/from16 v12, v52

    .end local v45    # "item$iv$iv$iv":Ljava/lang/Object;
    goto :goto_3d

    .line 2000
    .end local v46    # "index$iv$iv$iv":I
    .end local v49    # "$i$f$flatMap":I
    .end local v51    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v52    # "$i$f$flatMapTo":I
    .local v9, "$i$f$flatMap":I
    .local v11, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v12    # "$i$f$flatMapTo":I
    .restart local v40    # "destination$iv$iv":Ljava/util/Collection;
    .local v43, "index$iv$iv$iv":I
    :cond_52
    move/from16 v49, v9

    move-object/from16 v51, v11

    move/from16 v52, v12

    move-object/from16 v11, v40

    .line 2001
    .end local v9    # "$i$f$flatMap":I
    .end local v12    # "$i$f$flatMapTo":I
    .end local v40    # "destination$iv$iv":Ljava/util/Collection;
    .end local v41    # "$this$forEachIndexed$iv$iv$iv":Ljava/lang/Iterable;
    .end local v42    # "$i$f$forEachIndexed":I
    .end local v43    # "index$iv$iv$iv":I
    .local v11, "destination$iv$iv":Ljava/util/Collection;
    .restart local v49    # "$i$f$flatMap":I
    .restart local v51    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v52    # "$i$f$flatMapTo":I
    nop

    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v38    # "$i$f$filterIndexedTo":I
    .end local v39    # "$this$filterIndexedTo$iv$iv":Ljava/lang/Iterable;
    move-object v9, v11

    check-cast v9, Ljava/util/List;

    .line 1994
    nop

    .end local v36    # "$this$filterIndexed$iv":Ljava/lang/Iterable;
    .end local v37    # "$i$f$filterIndexed":I
    check-cast v9, Ljava/lang/Iterable;

    .line 631
    nop

    .line 1993
    .end local v7    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v15    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v23    # "$i$a$-flatMap-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$romPaletteIds$1":I
    move-object v7, v9

    .line 2002
    .local v7, "list$iv$iv":Ljava/lang/Iterable;
    invoke-static {v10, v7}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    move-object/from16 v7, v33

    move/from16 v9, v49

    move-object/from16 v11, v51

    goto/16 :goto_3c

    .line 2004
    .end local v14    # "element$iv$iv":Ljava/lang/Object;
    .end local v33    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v49    # "$i$f$flatMap":I
    .end local v51    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v52    # "$i$f$flatMapTo":I
    .local v7, "$this$flatMap$iv":Ljava/lang/Iterable;
    .restart local v9    # "$i$f$flatMap":I
    .local v11, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v12    # "$i$f$flatMapTo":I
    :cond_53
    move-object/from16 v33, v7

    move/from16 v49, v9

    move-object/from16 v51, v11

    move/from16 v52, v12

    .end local v7    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$flatMap":I
    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$flatMapTo":I
    .restart local v33    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .restart local v49    # "$i$f$flatMap":I
    move-object v7, v10

    check-cast v7, Ljava/util/List;

    .line 1991
    nop

    .end local v33    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v49    # "$i$f$flatMap":I
    check-cast v7, Ljava/lang/Iterable;

    .line 632
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v7

    .line 629
    nop

    .line 633
    .local v7, "romPaletteIds":Ljava/util/List;
    move-object v9, v7

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$associateWith$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 2005
    .local v10, "$i$f$associateWith":I
    new-instance v11, Ljava/util/LinkedHashMap;

    const/16 v12, 0xa

    invoke-static {v9, v12}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-static {v13}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v12

    const/16 v13, 0x10

    invoke-static {v12, v13}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v12

    invoke-direct {v11, v12}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 2006
    .local v11, "result$iv":Ljava/util/LinkedHashMap;
    move-object v12, v9

    .local v12, "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 2007
    .local v13, "$i$f$associateWithTo":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_3f
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_54

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 2008
    .local v15, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v21, v7

    .end local v7    # "romPaletteIds":Ljava/util/List;
    .local v21, "romPaletteIds":Ljava/util/List;
    move-object v7, v11

    check-cast v7, Ljava/util/Map;

    move-object/from16 v23, v15

    check-cast v23, Ljava/lang/Number;

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Number;->intValue()I

    move-result v23

    .local v23, "paletteId":I
    const/16 v33, 0x0

    .line 634
    .local v33, "$i$a$-associateWith-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$paletteTableAddresses$1":I
    move-object/from16 v36, v9

    .end local v9    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .local v36, "$this$associateWith$iv":Ljava/lang/Iterable;
    add-int/lit8 v9, v23, -0x16

    move/from16 v37, v10

    .end local v10    # "$i$f$associateWith":I
    .local v37, "$i$f$associateWith":I
    int-to-long v9, v9

    const-wide/16 v29, 0x4

    mul-long v9, v9, v29

    const-wide/32 v38, 0x8133368

    add-long v9, v9, v38

    .end local v23    # "paletteId":I
    .end local v33    # "$i$a$-associateWith-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$paletteTableAddresses$1":I
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    .line 2008
    invoke-interface {v7, v15, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v7, v21

    move-object/from16 v9, v36

    move/from16 v10, v37

    goto :goto_3f

    .line 2010
    .end local v15    # "element$iv$iv":Ljava/lang/Object;
    .end local v21    # "romPaletteIds":Ljava/util/List;
    .end local v36    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .end local v37    # "$i$f$associateWith":I
    .restart local v7    # "romPaletteIds":Ljava/util/List;
    .restart local v9    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .restart local v10    # "$i$f$associateWith":I
    :cond_54
    move-object/from16 v21, v7

    move-object/from16 v36, v9

    move/from16 v37, v10

    .end local v7    # "romPaletteIds":Ljava/util/List;
    .end local v9    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$associateWith":I
    .restart local v21    # "romPaletteIds":Ljava/util/List;
    .restart local v36    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .restart local v37    # "$i$f$associateWith":I
    move-object v7, v11

    check-cast v7, Ljava/util/Map;

    .line 2006
    .end local v12    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$associateWithTo":I
    nop

    .line 633
    .end local v11    # "result$iv":Ljava/util/LinkedHashMap;
    .end local v36    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .end local v37    # "$i$f$associateWith":I
    nop

    .line 636
    .local v7, "paletteTableAddresses":Ljava/util/Map;
    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v9

    invoke-static {v9, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 2011
    .local v10, "$i$f$map":I
    new-instance v11, Ljava/util/ArrayList;

    const/16 v12, 0xa

    invoke-static {v9, v12}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v11, v13}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v11, Ljava/util/Collection;

    .local v11, "destination$iv$iv":Ljava/util/Collection;
    move-object v12, v9

    .local v12, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 2012
    .local v13, "$i$f$mapTo":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_40
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_55

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 2013
    .local v15, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v23, v9

    .end local v9    # "$this$map$iv":Ljava/lang/Iterable;
    .local v23, "$this$map$iv":Ljava/lang/Iterable;
    move-object v9, v15

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v9, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    const/16 v33, 0x0

    .line 636
    .local v33, "$i$a$-map-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$offsetSprites$1":I
    move/from16 v36, v10

    .end local v10    # "$i$f$map":I
    .local v36, "$i$f$map":I
    move-object v10, v1

    check-cast v10, Ljava/util/Map;

    invoke-static {v10, v9}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getSpriteIndex()I

    move-result v9

    .end local v9    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v33    # "$i$a$-map-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$offsetSprites$1":I
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 2013
    invoke-interface {v11, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v9, v23

    move/from16 v10, v36

    goto :goto_40

    .line 2014
    .end local v15    # "item$iv$iv":Ljava/lang/Object;
    .end local v23    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v36    # "$i$f$map":I
    .local v9, "$this$map$iv":Ljava/lang/Iterable;
    .restart local v10    # "$i$f$map":I
    :cond_55
    move-object/from16 v23, v9

    move/from16 v36, v10

    .end local v9    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$map":I
    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$mapTo":I
    .restart local v23    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v36    # "$i$f$map":I
    move-object v9, v11

    check-cast v9, Ljava/util/List;

    .line 2011
    nop

    .end local v23    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v36    # "$i$f$map":I
    check-cast v9, Ljava/lang/Iterable;

    .line 636
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v9

    .line 637
    .local v9, "offsetSprites":Ljava/util/List;
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v10

    move-object v11, v10

    .local v11, "$this$resolveStaticCompositeNpcSources_u24lambda_u2493":Ljava/util/List;
    const/4 v12, 0x0

    .line 638
    .local v12, "$i$a$-buildList-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$structureRequests$1":I
    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v13

    check-cast v13, Ljava/lang/Iterable;

    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v13

    check-cast v13, Ljava/lang/Iterable;

    .local v13, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 2015
    .local v14, "$i$f$forEach":I
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_41
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_56

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    .local v23, "element$iv":Ljava/lang/Object;
    move-object/from16 v33, v23

    check-cast v33, Ljava/lang/Number;

    invoke-virtual/range {v33 .. v33}, Ljava/lang/Number;->longValue()J

    move-result-wide v36

    .local v36, "it":J
    const/16 v33, 0x0

    .line 638
    .local v33, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$structureRequests$1$1":I
    move/from16 v38, v12

    .end local v12    # "$i$a$-buildList-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$structureRequests$1":I
    .local v38, "$i$a$-buildList-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$structureRequests$1":I
    invoke-static/range {v36 .. v37}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    move-object/from16 v39, v13

    const/16 v22, 0x4

    .end local v13    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v39, "$this$forEach$iv":Ljava/lang/Iterable;
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v12, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2015
    .end local v33    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$structureRequests$1$1":I
    .end local v36    # "it":J
    move/from16 v12, v38

    move-object/from16 v13, v39

    .end local v23    # "element$iv":Ljava/lang/Object;
    goto :goto_41

    .line 2016
    .end local v38    # "$i$a$-buildList-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$structureRequests$1":I
    .end local v39    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v12    # "$i$a$-buildList-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$structureRequests$1":I
    .restart local v13    # "$this$forEach$iv":Ljava/lang/Iterable;
    :cond_56
    move/from16 v38, v12

    move-object/from16 v39, v13

    .line 639
    .end local v12    # "$i$a$-buildList-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$structureRequests$1":I
    .end local v13    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$forEach":I
    .restart local v38    # "$i$a$-buildList-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$structureRequests$1":I
    invoke-interface {v7}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v12

    check-cast v12, Ljava/lang/Iterable;

    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v12

    check-cast v12, Ljava/lang/Iterable;

    .local v12, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 2017
    .local v13, "$i$f$forEach":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_42
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_57

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .local v15, "element$iv":Ljava/lang/Object;
    move-object/from16 v23, v15

    check-cast v23, Ljava/lang/Number;

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Number;->longValue()J

    move-result-wide v36

    .restart local v36    # "it":J
    const/16 v23, 0x0

    .line 639
    .local v23, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$structureRequests$1$2":I
    move-object/from16 v33, v12

    .end local v12    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v33, "$this$forEach$iv":Ljava/lang/Iterable;
    invoke-static/range {v36 .. v37}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    move/from16 v39, v13

    const/16 v22, 0x4

    .end local v13    # "$i$f$forEach":I
    .local v39, "$i$f$forEach":I
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v12, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2017
    .end local v23    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$structureRequests$1$2":I
    .end local v36    # "it":J
    move-object/from16 v12, v33

    move/from16 v13, v39

    .end local v15    # "element$iv":Ljava/lang/Object;
    goto :goto_42

    .line 2018
    .end local v33    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v39    # "$i$f$forEach":I
    .restart local v12    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v13    # "$i$f$forEach":I
    :cond_57
    move-object/from16 v33, v12

    move/from16 v39, v13

    const/16 v22, 0x4

    .line 640
    .end local v12    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$forEach":I
    const-wide/32 v12, 0x89fb770

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v14, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    invoke-interface {v11, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 641
    move-object v14, v9

    check-cast v14, Ljava/lang/Iterable;

    .local v14, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 2019
    .local v15, "$i$f$forEach":I
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v23

    :goto_43
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->hasNext()Z

    move-result v33

    const-wide/16 v36, 0x2

    const-wide/32 v39, 0x89fb780

    if-eqz v33, :cond_58

    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v33

    .local v33, "element$iv":Ljava/lang/Object;
    move-object/from16 v41, v33

    check-cast v41, Ljava/lang/Number;

    invoke-virtual/range {v41 .. v41}, Ljava/lang/Number;->intValue()I

    move-result v12

    .local v12, "spriteIndex":I
    const/4 v13, 0x0

    .line 642
    .local v13, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$structureRequests$1$3":I
    move/from16 v44, v13

    move-object/from16 v41, v14

    .end local v13    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$structureRequests$1$3":I
    .end local v14    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v41, "$this$forEach$iv":Ljava/lang/Iterable;
    .local v44, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$structureRequests$1$3":I
    int-to-long v13, v12

    mul-long v13, v13, v36

    add-long v13, v13, v39

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    move/from16 v45, v12

    const/4 v14, 0x2

    .end local v12    # "spriteIndex":I
    .local v45, "spriteIndex":I
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v13, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 643
    nop

    .line 2019
    .end local v44    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$structureRequests$1$3":I
    .end local v45    # "spriteIndex":I
    move-object/from16 v14, v41

    const-wide/32 v12, 0x89fb770

    .end local v33    # "element$iv":Ljava/lang/Object;
    goto :goto_43

    .line 2020
    .end local v41    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v14    # "$this$forEach$iv":Ljava/lang/Iterable;
    :cond_58
    move-object/from16 v41, v14

    .line 644
    .end local v14    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$forEach":I
    nop

    .line 637
    .end local v11    # "$this$resolveStaticCompositeNpcSources_u24lambda_u2493":Ljava/util/List;
    .end local v38    # "$i$a$-buildList-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$structureRequests$1":I
    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    .line 645
    .local v10, "structureRequests":Ljava/util/List;
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v50, 0x2

    const/16 v51, 0x0

    const-wide/16 v48, 0x0

    move-object/from16 v46, v11

    move-object/from16 v47, v10

    invoke-static/range {v46 .. v51}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v11

    .line 646
    .local v11, "structures":Ljava/util/Map;
    const-wide/32 v12, 0x89fb770

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v11, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [B

    if-eqz v12, :cond_95

    move-object v13, v12

    .line 1694
    .local v13, "it":[B
    const/4 v14, 0x0

    .line 646
    .local v14, "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$offsetRoot$1":I
    array-length v15, v13

    move-object/from16 v23, v10

    const/4 v10, 0x4

    .end local v10    # "structureRequests":Ljava/util/List;
    .local v23, "structureRequests":Ljava/util/List;
    if-lt v15, v10, :cond_59

    const/4 v10, 0x1

    goto :goto_44

    :cond_59
    const/4 v10, 0x0

    .end local v13    # "it":[B
    .end local v14    # "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$offsetRoot$1":I
    :goto_44
    if-eqz v10, :cond_5a

    goto :goto_45

    :cond_5a
    const/4 v12, 0x0

    :goto_45
    if-nez v12, :cond_5b

    move-object/from16 v33, v1

    move-object/from16 v27, v3

    move-object/from16 v70, v5

    move-object/from16 v58, v6

    move-object/from16 v50, v7

    move-object/from16 v53, v9

    move-object v5, v2

    goto/16 :goto_6d

    :cond_5b
    move-object v10, v12

    .line 647
    .local v10, "offsetRoot":[B
    const/4 v12, 0x0

    invoke-direct {v0, v10, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u32([BI)J

    move-result-wide v13

    .line 648
    .local v13, "offsetDataBase":J
    const-wide/16 v44, 0x1

    cmp-long v12, v44, v13

    if-gtz v12, :cond_5c

    const-wide/32 v46, 0x10000

    cmp-long v12, v13, v46

    if-gez v12, :cond_5c

    const/4 v12, 0x1

    goto :goto_46

    :cond_5c
    const/4 v12, 0x0

    :goto_46
    if-nez v12, :cond_5d

    .line 649
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticCompositeNpcs:Ljava/util/Set;

    check-cast v12, Ljava/util/Collection;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v15

    invoke-static {v15, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, Ljava/lang/Iterable;

    invoke-static {v12, v15}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    .line 650
    return-void

    .line 653
    :cond_5d
    move-object v8, v9

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 2021
    .local v12, "$i$f$mapNotNull":I
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    check-cast v15, Ljava/util/Collection;

    .local v15, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v33, v8

    .local v33, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/16 v38, 0x0

    .line 2029
    .local v38, "$i$f$mapNotNullTo":I
    move-object/from16 v41, v33

    .local v41, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v46, 0x0

    .line 2030
    .local v46, "$i$f$forEach":I
    invoke-interface/range {v41 .. v41}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v47

    :goto_47
    invoke-interface/range {v47 .. v47}, Ljava/util/Iterator;->hasNext()Z

    move-result v48

    if-eqz v48, :cond_63

    invoke-interface/range {v47 .. v47}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v48

    .local v48, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v49, v48

    .local v49, "element$iv$iv":Ljava/lang/Object;
    const/16 v50, 0x0

    .line 2029
    .local v50, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v51, v49

    check-cast v51, Ljava/lang/Number;

    move-object/from16 v52, v8

    .end local v8    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v52, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    invoke-virtual/range {v51 .. v51}, Ljava/lang/Number;->intValue()I

    move-result v8

    .local v8, "spriteIndex":I
    const/16 v51, 0x0

    .line 654
    .local v51, "$i$a$-mapNotNull-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$firstLevelOffsets$1":I
    move-object/from16 v53, v9

    move-object/from16 v54, v10

    .end local v9    # "offsetSprites":Ljava/util/List;
    .end local v10    # "offsetRoot":[B
    .local v53, "offsetSprites":Ljava/util/List;
    .local v54, "offsetRoot":[B
    int-to-long v9, v8

    mul-long v9, v9, v36

    add-long v9, v9, v39

    .line 655
    .local v9, "address":J
    move/from16 v55, v12

    .end local v12    # "$i$f$mapNotNull":I
    .local v55, "$i$f$mapNotNull":I
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [B

    if-eqz v12, :cond_61

    move-object/from16 v56, v12

    .line 1694
    .local v56, "it":[B
    const/16 v57, 0x0

    .line 655
    .local v57, "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$firstLevelOffsets$1$1":I
    move-wide/from16 v58, v9

    move-object/from16 v9, v56

    .end local v56    # "it":[B
    .local v9, "it":[B
    .local v58, "address":J
    array-length v10, v9

    const/4 v9, 0x2

    .end local v9    # "it":[B
    .restart local v56    # "it":[B
    if-lt v10, v9, :cond_5e

    const/4 v9, 0x1

    goto :goto_48

    :cond_5e
    const/4 v9, 0x0

    .end local v56    # "it":[B
    .end local v57    # "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$firstLevelOffsets$1$1":I
    :goto_48
    if-eqz v9, :cond_5f

    goto :goto_49

    :cond_5f
    const/4 v12, 0x0

    :goto_49
    if-eqz v12, :cond_60

    const/4 v9, 0x0

    invoke-direct {v0, v12, v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v10

    .line 1694
    .local v10, "it":I
    const/4 v9, 0x0

    .line 655
    .local v9, "$i$a$-let-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$firstLevelOffsets$1$2":I
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    move/from16 v56, v8

    .end local v8    # "spriteIndex":I
    .local v56, "spriteIndex":I
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v12, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    .end local v9    # "$i$a$-let-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$firstLevelOffsets$1$2":I
    .end local v10    # "it":I
    goto :goto_4b

    .end local v56    # "spriteIndex":I
    .restart local v8    # "spriteIndex":I
    :cond_60
    move/from16 v56, v8

    .end local v8    # "spriteIndex":I
    .restart local v56    # "spriteIndex":I
    goto :goto_4a

    .end local v56    # "spriteIndex":I
    .end local v58    # "address":J
    .restart local v8    # "spriteIndex":I
    .local v9, "address":J
    :cond_61
    move/from16 v56, v8

    move-wide/from16 v58, v9

    .end local v8    # "spriteIndex":I
    .end local v9    # "address":J
    .restart local v56    # "spriteIndex":I
    .restart local v58    # "address":J
    :goto_4a
    const/4 v8, 0x0

    .line 2029
    .end local v51    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$firstLevelOffsets$1":I
    .end local v56    # "spriteIndex":I
    .end local v58    # "address":J
    :goto_4b
    if-eqz v8, :cond_62

    .line 2031
    .local v8, "it$iv$iv":Ljava/lang/Object;
    const/4 v9, 0x0

    .line 2029
    .local v9, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v15, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2030
    .end local v8    # "it$iv$iv":Ljava/lang/Object;
    .end local v9    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v49    # "element$iv$iv":Ljava/lang/Object;
    .end local v50    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_62
    move-object/from16 v8, v52

    move-object/from16 v9, v53

    move-object/from16 v10, v54

    move/from16 v12, v55

    .end local v48    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_47

    .line 2032
    .end local v52    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v53    # "offsetSprites":Ljava/util/List;
    .end local v54    # "offsetRoot":[B
    .end local v55    # "$i$f$mapNotNull":I
    .local v8, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v9, "offsetSprites":Ljava/util/List;
    .local v10, "offsetRoot":[B
    .restart local v12    # "$i$f$mapNotNull":I
    :cond_63
    move-object/from16 v52, v8

    move-object/from16 v53, v9

    move-object/from16 v54, v10

    move/from16 v55, v12

    .line 2033
    .end local v8    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v9    # "offsetSprites":Ljava/util/List;
    .end local v10    # "offsetRoot":[B
    .end local v12    # "$i$f$mapNotNull":I
    .end local v41    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v46    # "$i$f$forEach":I
    .restart local v52    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v53    # "offsetSprites":Ljava/util/List;
    .restart local v54    # "offsetRoot":[B
    .restart local v55    # "$i$f$mapNotNull":I
    nop

    .end local v15    # "destination$iv$iv":Ljava/util/Collection;
    .end local v33    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v38    # "$i$f$mapNotNullTo":I
    move-object v8, v15

    check-cast v8, Ljava/util/List;

    .line 2021
    nop

    .end local v52    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v55    # "$i$f$mapNotNull":I
    check-cast v8, Ljava/lang/Iterable;

    .line 656
    invoke-static {v8}, Lkotlin/collections/MapsKt;->toMap(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v8

    .line 653
    nop

    .line 657
    .local v8, "firstLevelOffsets":Ljava/util/Map;
    move-object v9, v3

    check-cast v9, Ljava/util/Map;

    .local v9, "$this$mapNotNull$iv":Ljava/util/Map;
    const/4 v10, 0x0

    .line 2034
    .local v10, "$i$f$mapNotNull":I
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    check-cast v12, Ljava/util/Collection;

    .local v12, "destination$iv$iv":Ljava/util/Collection;
    move-object v15, v9

    .local v15, "$this$mapNotNullTo$iv$iv":Ljava/util/Map;
    const/16 v33, 0x0

    .line 2042
    .local v33, "$i$f$mapNotNullTo":I
    move-object/from16 v36, v15

    .local v36, "$this$forEach$iv$iv$iv":Ljava/util/Map;
    const/16 v37, 0x0

    .line 2043
    .local v37, "$i$f$forEach":I
    invoke-interface/range {v36 .. v36}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v38

    invoke-interface/range {v38 .. v38}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v38

    :goto_4c
    invoke-interface/range {v38 .. v38}, Ljava/util/Iterator;->hasNext()Z

    move-result v39

    if-eqz v39, :cond_68

    invoke-interface/range {v38 .. v38}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v39

    check-cast v39, Ljava/util/Map$Entry;

    .local v39, "element$iv$iv$iv":Ljava/util/Map$Entry;
    move-object/from16 v40, v39

    .local v40, "element$iv$iv":Ljava/util/Map$Entry;
    const/16 v41, 0x0

    .line 2042
    .local v41, "$i$a$-forEach-MapsKt___MapsKt$mapNotNullTo$1$iv$iv":I
    const/16 v46, 0x0

    .line 657
    .local v46, "$i$a$-mapNotNull-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$mappingAddresses$1":I
    invoke-interface/range {v40 .. v40}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v47

    move-object/from16 v48, v9

    .end local v9    # "$this$mapNotNull$iv":Ljava/util/Map;
    .local v48, "$this$mapNotNull$iv":Ljava/util/Map;
    move-object/from16 v9, v47

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v9, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    invoke-interface/range {v40 .. v40}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v47

    move/from16 v49, v10

    .end local v10    # "$i$f$mapNotNull":I
    .local v49, "$i$f$mapNotNull":I
    move-object/from16 v10, v47

    check-cast v10, Ljava/util/List;

    .line 658
    .local v10, "indices":Ljava/util/List;
    move-object/from16 v47, v15

    .end local v15    # "$this$mapNotNullTo$iv$iv":Ljava/util/Map;
    .local v47, "$this$mapNotNullTo$iv$iv":Ljava/util/Map;
    move-object v15, v1

    check-cast v15, Ljava/util/Map;

    invoke-static {v15, v9}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;

    .line 659
    .local v15, "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getSpriteIndex()I

    move-result v50

    move-object/from16 v51, v15

    .end local v15    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .local v51, "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    invoke-static/range {v50 .. v50}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v8, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    if-eqz v15, :cond_66

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 660
    .local v15, "firstLevel":I
    move-object/from16 v50, v7

    move-object/from16 v52, v8

    .end local v7    # "paletteTableAddresses":Ljava/util/Map;
    .end local v8    # "firstLevelOffsets":Ljava/util/Map;
    .local v50, "paletteTableAddresses":Ljava/util/Map;
    .local v52, "firstLevelOffsets":Ljava/util/Map;
    int-to-long v7, v15

    const-wide/32 v42, 0x89fb770

    add-long v7, v7, v42

    move/from16 v55, v15

    const/4 v15, 0x1

    .end local v15    # "firstLevel":I
    .local v55, "firstLevel":I
    invoke-interface {v10, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v56

    check-cast v56, Ljava/lang/Number;

    invoke-virtual/range {v56 .. v56}, Ljava/lang/Number;->longValue()J

    move-result-wide v56

    add-long v7, v7, v56

    .line 661
    .local v7, "address":J
    sget-object v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v15}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v56

    invoke-virtual {v15}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v58

    cmp-long v15, v7, v58

    if-gtz v15, :cond_64

    cmp-long v15, v56, v7

    if-gtz v15, :cond_64

    const/4 v15, 0x1

    goto :goto_4d

    :cond_64
    const/4 v15, 0x0

    :goto_4d
    if-eqz v15, :cond_65

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-static {v9, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v15

    goto :goto_4e

    :cond_65
    const/4 v15, 0x0

    goto :goto_4e

    .line 659
    .end local v50    # "paletteTableAddresses":Ljava/util/Map;
    .end local v52    # "firstLevelOffsets":Ljava/util/Map;
    .end local v55    # "firstLevel":I
    .local v7, "paletteTableAddresses":Ljava/util/Map;
    .restart local v8    # "firstLevelOffsets":Ljava/util/Map;
    :cond_66
    move-object/from16 v50, v7

    move-object/from16 v52, v8

    .end local v7    # "paletteTableAddresses":Ljava/util/Map;
    .end local v8    # "firstLevelOffsets":Ljava/util/Map;
    .restart local v50    # "paletteTableAddresses":Ljava/util/Map;
    .restart local v52    # "firstLevelOffsets":Ljava/util/Map;
    const/4 v15, 0x0

    .line 2042
    .end local v9    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v10    # "indices":Ljava/util/List;
    .end local v46    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$mappingAddresses$1":I
    .end local v51    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    :goto_4e
    if-eqz v15, :cond_67

    move-object v7, v15

    .line 2044
    .local v7, "it$iv$iv":Ljava/lang/Object;
    const/4 v8, 0x0

    .line 2042
    .local v8, "$i$a$-let-MapsKt___MapsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v12, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2043
    .end local v7    # "it$iv$iv":Ljava/lang/Object;
    .end local v8    # "$i$a$-let-MapsKt___MapsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v40    # "element$iv$iv":Ljava/util/Map$Entry;
    .end local v41    # "$i$a$-forEach-MapsKt___MapsKt$mapNotNullTo$1$iv$iv":I
    :cond_67
    move-object/from16 v15, v47

    move-object/from16 v9, v48

    move/from16 v10, v49

    move-object/from16 v7, v50

    move-object/from16 v8, v52

    .end local v39    # "element$iv$iv$iv":Ljava/util/Map$Entry;
    goto/16 :goto_4c

    .line 2045
    .end local v47    # "$this$mapNotNullTo$iv$iv":Ljava/util/Map;
    .end local v48    # "$this$mapNotNull$iv":Ljava/util/Map;
    .end local v49    # "$i$f$mapNotNull":I
    .end local v50    # "paletteTableAddresses":Ljava/util/Map;
    .end local v52    # "firstLevelOffsets":Ljava/util/Map;
    .local v7, "paletteTableAddresses":Ljava/util/Map;
    .local v8, "firstLevelOffsets":Ljava/util/Map;
    .local v9, "$this$mapNotNull$iv":Ljava/util/Map;
    .local v10, "$i$f$mapNotNull":I
    .local v15, "$this$mapNotNullTo$iv$iv":Ljava/util/Map;
    :cond_68
    move-object/from16 v50, v7

    move-object/from16 v52, v8

    move-object/from16 v48, v9

    move/from16 v49, v10

    move-object/from16 v47, v15

    .line 2046
    .end local v7    # "paletteTableAddresses":Ljava/util/Map;
    .end local v8    # "firstLevelOffsets":Ljava/util/Map;
    .end local v9    # "$this$mapNotNull$iv":Ljava/util/Map;
    .end local v10    # "$i$f$mapNotNull":I
    .end local v15    # "$this$mapNotNullTo$iv$iv":Ljava/util/Map;
    .end local v36    # "$this$forEach$iv$iv$iv":Ljava/util/Map;
    .end local v37    # "$i$f$forEach":I
    .restart local v47    # "$this$mapNotNullTo$iv$iv":Ljava/util/Map;
    .restart local v48    # "$this$mapNotNull$iv":Ljava/util/Map;
    .restart local v49    # "$i$f$mapNotNull":I
    .restart local v50    # "paletteTableAddresses":Ljava/util/Map;
    .restart local v52    # "firstLevelOffsets":Ljava/util/Map;
    nop

    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .end local v33    # "$i$f$mapNotNullTo":I
    .end local v47    # "$this$mapNotNullTo$iv$iv":Ljava/util/Map;
    move-object v7, v12

    check-cast v7, Ljava/util/List;

    .line 2034
    nop

    .end local v48    # "$this$mapNotNull$iv":Ljava/util/Map;
    .end local v49    # "$i$f$mapNotNull":I
    check-cast v7, Ljava/lang/Iterable;

    .line 662
    invoke-static {v7}, Lkotlin/collections/MapsKt;->toMap(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v7

    .line 657
    nop

    .line 663
    .local v7, "mappingAddresses":Ljava/util/Map;
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-interface {v7}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 2047
    .local v10, "$i$f$map":I
    new-instance v12, Ljava/util/ArrayList;

    move/from16 v33, v10

    const/16 v15, 0xa

    .end local v10    # "$i$f$map":I
    .local v33, "$i$f$map":I
    invoke-static {v9, v15}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v12, v10}, Ljava/util/ArrayList;-><init>(I)V

    move-object v10, v12

    check-cast v10, Ljava/util/Collection;

    .local v10, "destination$iv$iv":Ljava/util/Collection;
    move-object v12, v9

    .local v12, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 2048
    .local v15, "$i$f$mapTo":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v36

    :goto_4f
    invoke-interface/range {v36 .. v36}, Ljava/util/Iterator;->hasNext()Z

    move-result v37

    if-eqz v37, :cond_69

    invoke-interface/range {v36 .. v36}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v37

    .line 2049
    .local v37, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v38, v37

    check-cast v38, Ljava/lang/Number;

    invoke-virtual/range {v38 .. v38}, Ljava/lang/Number;->longValue()J

    move-result-wide v38

    .local v38, "it":J
    const/16 v40, 0x0

    .line 663
    .local v40, "$i$a$-map-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$mappingReplies$1":I
    move-object/from16 v41, v9

    .end local v9    # "$this$map$iv":Ljava/lang/Iterable;
    .local v41, "$this$map$iv":Ljava/lang/Iterable;
    invoke-static/range {v38 .. v39}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    move-object/from16 v46, v12

    const/16 v20, 0x1

    .end local v12    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v46, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v9, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    .line 2049
    .end local v38    # "it":J
    .end local v40    # "$i$a$-map-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$mappingReplies$1":I
    invoke-interface {v10, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v9, v41

    move-object/from16 v12, v46

    goto :goto_4f

    .line 2050
    .end local v37    # "item$iv$iv":Ljava/lang/Object;
    .end local v41    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v46    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v9    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v12    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    :cond_69
    move-object/from16 v41, v9

    move-object/from16 v46, v12

    .end local v9    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$mapTo":I
    .restart local v41    # "$this$map$iv":Ljava/lang/Iterable;
    move-object/from16 v37, v10

    check-cast v37, Ljava/util/List;

    .line 2047
    nop

    .line 663
    .end local v33    # "$i$f$map":I
    .end local v41    # "$this$map$iv":Ljava/lang/Iterable;
    const/16 v40, 0x2

    const/16 v41, 0x0

    const-wide/16 v38, 0x0

    move-object/from16 v36, v8

    invoke-static/range {v36 .. v41}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v8

    .line 664
    .local v8, "mappingReplies":Ljava/util/Map;
    move-object v9, v7

    .local v9, "$this$mapNotNull$iv":Ljava/util/Map;
    const/4 v10, 0x0

    .line 2051
    .local v10, "$i$f$mapNotNull":I
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    check-cast v12, Ljava/util/Collection;

    .local v12, "destination$iv$iv":Ljava/util/Collection;
    move-object v15, v9

    .local v15, "$this$mapNotNullTo$iv$iv":Ljava/util/Map;
    const/16 v33, 0x0

    .line 2059
    .local v33, "$i$f$mapNotNullTo":I
    move-object/from16 v36, v15

    .restart local v36    # "$this$forEach$iv$iv$iv":Ljava/util/Map;
    const/16 v37, 0x0

    .line 2060
    .local v37, "$i$f$forEach":I
    invoke-interface/range {v36 .. v36}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v38

    invoke-interface/range {v38 .. v38}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v38

    :goto_50
    invoke-interface/range {v38 .. v38}, Ljava/util/Iterator;->hasNext()Z

    move-result v39

    if-eqz v39, :cond_70

    invoke-interface/range {v38 .. v38}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v39

    check-cast v39, Ljava/util/Map$Entry;

    .restart local v39    # "element$iv$iv$iv":Ljava/util/Map$Entry;
    move-object/from16 v40, v39

    .local v40, "element$iv$iv":Ljava/util/Map$Entry;
    const/16 v41, 0x0

    .line 2059
    .local v41, "$i$a$-forEach-MapsKt___MapsKt$mapNotNullTo$1$iv$iv":I
    const/16 v46, 0x0

    .line 664
    .local v46, "$i$a$-mapNotNull-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$offsetAddresses$1":I
    invoke-interface/range {v40 .. v40}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v47

    move-object/from16 v48, v7

    .end local v7    # "mappingAddresses":Ljava/util/Map;
    .local v48, "mappingAddresses":Ljava/util/Map;
    move-object/from16 v7, v47

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v7, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    invoke-interface/range {v40 .. v40}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v47

    check-cast v47, Ljava/lang/Number;

    invoke-virtual/range {v47 .. v47}, Ljava/lang/Number;->longValue()J

    move-result-wide v55

    .line 665
    .local v55, "address":J
    move-object/from16 v47, v9

    .end local v9    # "$this$mapNotNull$iv":Ljava/util/Map;
    .local v47, "$this$mapNotNull$iv":Ljava/util/Map;
    invoke-static/range {v55 .. v56}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    if-eqz v9, :cond_6e

    invoke-static {v9}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v9

    if-eqz v9, :cond_6e

    invoke-virtual {v9}, Ljava/lang/Byte;->byteValue()B

    move-result v9

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v9

    .line 666
    .local v9, "tableIndex":I
    const-wide/32 v42, 0x89fb770

    add-long v57, v13, v42

    move-wide/from16 v59, v13

    .end local v13    # "offsetDataBase":J
    .local v59, "offsetDataBase":J
    int-to-long v13, v9

    const-wide/16 v29, 0x4

    mul-long v13, v13, v29

    add-long v57, v57, v13

    .line 667
    .local v57, "offsetAddress":J
    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v13}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v61

    invoke-virtual {v13}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v13

    cmp-long v13, v57, v13

    if-gtz v13, :cond_6a

    cmp-long v13, v61, v57

    if-gtz v13, :cond_6a

    const/4 v13, 0x1

    goto :goto_51

    :cond_6a
    const/4 v13, 0x0

    :goto_51
    if-eqz v13, :cond_6c

    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v13}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v61

    invoke-virtual {v13}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v13

    move-object/from16 v49, v8

    move/from16 v51, v9

    move/from16 v27, v10

    const/4 v8, 0x3

    .end local v8    # "mappingReplies":Ljava/util/Map;
    .end local v9    # "tableIndex":I
    .end local v10    # "$i$f$mapNotNull":I
    .local v27, "$i$f$mapNotNull":I
    .local v49, "mappingReplies":Ljava/util/Map;
    .local v51, "tableIndex":I
    int-to-long v9, v8

    add-long v9, v57, v9

    cmp-long v61, v61, v9

    if-gtz v61, :cond_6b

    cmp-long v9, v9, v13

    if-gtz v9, :cond_6b

    const/4 v9, 0x1

    goto :goto_52

    :cond_6b
    const/4 v9, 0x0

    :goto_52
    if-eqz v9, :cond_6d

    invoke-static/range {v57 .. v58}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v7, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    goto :goto_53

    .end local v27    # "$i$f$mapNotNull":I
    .end local v49    # "mappingReplies":Ljava/util/Map;
    .end local v51    # "tableIndex":I
    .restart local v8    # "mappingReplies":Ljava/util/Map;
    .restart local v9    # "tableIndex":I
    .restart local v10    # "$i$f$mapNotNull":I
    :cond_6c
    move-object/from16 v49, v8

    move/from16 v51, v9

    move/from16 v27, v10

    const/4 v8, 0x3

    .end local v8    # "mappingReplies":Ljava/util/Map;
    .end local v9    # "tableIndex":I
    .end local v10    # "$i$f$mapNotNull":I
    .restart local v27    # "$i$f$mapNotNull":I
    .restart local v49    # "mappingReplies":Ljava/util/Map;
    .restart local v51    # "tableIndex":I
    :cond_6d
    const/4 v9, 0x0

    goto :goto_53

    .line 665
    .end local v27    # "$i$f$mapNotNull":I
    .end local v49    # "mappingReplies":Ljava/util/Map;
    .end local v51    # "tableIndex":I
    .end local v57    # "offsetAddress":J
    .end local v59    # "offsetDataBase":J
    .restart local v8    # "mappingReplies":Ljava/util/Map;
    .restart local v10    # "$i$f$mapNotNull":I
    .restart local v13    # "offsetDataBase":J
    :cond_6e
    move-object/from16 v49, v8

    move/from16 v27, v10

    move-wide/from16 v59, v13

    const/4 v8, 0x3

    const-wide/16 v29, 0x4

    const-wide/32 v42, 0x89fb770

    .end local v8    # "mappingReplies":Ljava/util/Map;
    .end local v10    # "$i$f$mapNotNull":I
    .end local v13    # "offsetDataBase":J
    .restart local v27    # "$i$f$mapNotNull":I
    .restart local v49    # "mappingReplies":Ljava/util/Map;
    .restart local v59    # "offsetDataBase":J
    const/4 v9, 0x0

    .line 2059
    .end local v7    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v46    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$offsetAddresses$1":I
    .end local v55    # "address":J
    :goto_53
    if-eqz v9, :cond_6f

    move-object v7, v9

    .line 2061
    .local v7, "it$iv$iv":Ljava/lang/Object;
    const/4 v9, 0x0

    .line 2059
    .local v9, "$i$a$-let-MapsKt___MapsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v12, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2060
    .end local v7    # "it$iv$iv":Ljava/lang/Object;
    .end local v9    # "$i$a$-let-MapsKt___MapsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v40    # "element$iv$iv":Ljava/util/Map$Entry;
    .end local v41    # "$i$a$-forEach-MapsKt___MapsKt$mapNotNullTo$1$iv$iv":I
    :cond_6f
    move/from16 v10, v27

    move-object/from16 v9, v47

    move-object/from16 v7, v48

    move-object/from16 v8, v49

    move-wide/from16 v13, v59

    .end local v39    # "element$iv$iv$iv":Ljava/util/Map$Entry;
    goto/16 :goto_50

    .line 2062
    .end local v27    # "$i$f$mapNotNull":I
    .end local v47    # "$this$mapNotNull$iv":Ljava/util/Map;
    .end local v48    # "mappingAddresses":Ljava/util/Map;
    .end local v49    # "mappingReplies":Ljava/util/Map;
    .end local v59    # "offsetDataBase":J
    .local v7, "mappingAddresses":Ljava/util/Map;
    .restart local v8    # "mappingReplies":Ljava/util/Map;
    .local v9, "$this$mapNotNull$iv":Ljava/util/Map;
    .restart local v10    # "$i$f$mapNotNull":I
    .restart local v13    # "offsetDataBase":J
    :cond_70
    move-object/from16 v48, v7

    move-object/from16 v49, v8

    move-object/from16 v47, v9

    move/from16 v27, v10

    move-wide/from16 v59, v13

    .line 2063
    .end local v7    # "mappingAddresses":Ljava/util/Map;
    .end local v8    # "mappingReplies":Ljava/util/Map;
    .end local v9    # "$this$mapNotNull$iv":Ljava/util/Map;
    .end local v10    # "$i$f$mapNotNull":I
    .end local v13    # "offsetDataBase":J
    .end local v36    # "$this$forEach$iv$iv$iv":Ljava/util/Map;
    .end local v37    # "$i$f$forEach":I
    .restart local v27    # "$i$f$mapNotNull":I
    .restart local v47    # "$this$mapNotNull$iv":Ljava/util/Map;
    .restart local v48    # "mappingAddresses":Ljava/util/Map;
    .restart local v49    # "mappingReplies":Ljava/util/Map;
    .restart local v59    # "offsetDataBase":J
    nop

    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .end local v15    # "$this$mapNotNullTo$iv$iv":Ljava/util/Map;
    .end local v33    # "$i$f$mapNotNullTo":I
    move-object v7, v12

    check-cast v7, Ljava/util/List;

    .line 2051
    nop

    .end local v27    # "$i$f$mapNotNull":I
    .end local v47    # "$this$mapNotNull$iv":Ljava/util/Map;
    check-cast v7, Ljava/lang/Iterable;

    .line 668
    invoke-static {v7}, Lkotlin/collections/MapsKt;->toMap(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v7

    .line 664
    nop

    .line 669
    .local v7, "offsetAddresses":Ljava/util/Map;
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-interface {v7}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 2064
    .local v10, "$i$f$map":I
    new-instance v12, Ljava/util/ArrayList;

    const/16 v13, 0xa

    invoke-static {v9, v13}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v12, Ljava/util/Collection;

    .restart local v12    # "destination$iv$iv":Ljava/util/Collection;
    move-object v13, v9

    .local v13, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 2065
    .local v14, "$i$f$mapTo":I
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_54
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_71

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    .line 2066
    .local v18, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v27, v18

    check-cast v27, Ljava/lang/Number;

    invoke-virtual/range {v27 .. v27}, Ljava/lang/Number;->longValue()J

    move-result-wide v29

    .local v29, "it":J
    const/16 v27, 0x0

    .line 669
    .local v27, "$i$a$-map-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$offsetReplies$1":I
    move-object/from16 v33, v9

    .end local v9    # "$this$map$iv":Ljava/lang/Iterable;
    .local v33, "$this$map$iv":Ljava/lang/Iterable;
    invoke-static/range {v29 .. v30}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    move/from16 v36, v10

    const/16 v22, 0x4

    .end local v10    # "$i$f$map":I
    .local v36, "$i$f$map":I
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    .line 2066
    .end local v27    # "$i$a$-map-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$offsetReplies$1":I
    .end local v29    # "it":J
    invoke-interface {v12, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v9, v33

    move/from16 v10, v36

    goto :goto_54

    .line 2067
    .end local v18    # "item$iv$iv":Ljava/lang/Object;
    .end local v33    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v36    # "$i$f$map":I
    .restart local v9    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v10    # "$i$f$map":I
    :cond_71
    move-object/from16 v33, v9

    move/from16 v36, v10

    .end local v9    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$map":I
    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .end local v13    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$mapTo":I
    .restart local v33    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v36    # "$i$f$map":I
    move-object/from16 v37, v12

    check-cast v37, Ljava/util/List;

    .line 2064
    nop

    .line 669
    .end local v33    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v36    # "$i$f$map":I
    const/16 v40, 0x2

    const/16 v41, 0x0

    const-wide/16 v38, 0x0

    move-object/from16 v36, v8

    invoke-static/range {v36 .. v41}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v8

    .line 671
    .local v8, "offsetReplies":Ljava/util/Map;
    move-object v9, v3

    check-cast v9, Ljava/util/Map;

    .local v9, "$this$forEach$iv":Ljava/util/Map;
    const/4 v10, 0x0

    .line 2068
    .local v10, "$i$f$forEach":I
    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_55
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_94

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/Map$Entry;

    .local v13, "element$iv":Ljava/util/Map$Entry;
    const/4 v14, 0x0

    .line 671
    .local v14, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v15, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    invoke-interface {v13}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/util/List;

    .line 672
    .local v18, "indices":Ljava/util/List;
    move-object/from16 v27, v3

    .end local v3    # "frameIndices":Ljava/util/LinkedHashMap;
    .local v27, "frameIndices":Ljava/util/LinkedHashMap;
    move-object v3, v1

    check-cast v3, Ljava/util/Map;

    invoke-static {v3, v15}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;

    .line 673
    .local v3, "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    invoke-interface {v7, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v29

    check-cast v29, Ljava/lang/Long;

    if-eqz v29, :cond_93

    invoke-virtual/range {v29 .. v29}, Ljava/lang/Long;->longValue()J

    move-result-wide v29

    .line 674
    .local v29, "offsetAddress":J
    move-object/from16 v33, v1

    .end local v1    # "validated":Ljava/util/LinkedHashMap;
    .local v33, "validated":Ljava/util/LinkedHashMap;
    invoke-static/range {v29 .. v30}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-eqz v1, :cond_92

    move-object/from16 v36, v1

    .line 1694
    .local v36, "it":[B
    const/16 v37, 0x0

    .line 674
    .local v37, "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5$offsetBytes$1":I
    move-object/from16 v38, v1

    move-object/from16 v36, v7

    .end local v7    # "offsetAddresses":Ljava/util/Map;
    .local v1, "it":[B
    .local v36, "offsetAddresses":Ljava/util/Map;
    array-length v7, v1

    move-object/from16 v39, v1

    const/4 v1, 0x4

    .end local v1    # "it":[B
    .local v39, "it":[B
    if-lt v7, v1, :cond_72

    const/4 v1, 0x1

    goto :goto_56

    :cond_72
    const/4 v1, 0x0

    .end local v37    # "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5$offsetBytes$1":I
    .end local v39    # "it":[B
    :goto_56
    if-eqz v1, :cond_73

    move-object/from16 v1, v38

    goto :goto_57

    :cond_73
    const/4 v1, 0x0

    :goto_57
    if-nez v1, :cond_74

    move-object/from16 v79, v3

    move-object/from16 v70, v5

    move-object/from16 v58, v6

    move-object/from16 v38, v8

    move-object/from16 v55, v9

    move/from16 v56, v10

    move-object/from16 v57, v12

    move-object/from16 v51, v13

    move/from16 v74, v14

    move-object v3, v15

    const/4 v6, 0x2

    move-object v5, v2

    goto/16 :goto_6b

    .line 676
    .local v1, "offsetBytes":[B
    :cond_74
    invoke-interface/range {v18 .. v18}, Ljava/util/List;->size()I

    move-result v7

    invoke-direct {v0, v15, v7, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticCompositeOffsets(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;I[B)Ljava/util/List;

    move-result-object v7

    .line 677
    .local v7, "offsets":Ljava/util/List;
    if-eqz v7, :cond_91

    move-object/from16 v37, v1

    .end local v1    # "offsetBytes":[B
    .local v37, "offsetBytes":[B
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    move-object/from16 v38, v8

    .end local v8    # "offsetReplies":Ljava/util/Map;
    .local v38, "offsetReplies":Ljava/util/Map;
    invoke-interface/range {v18 .. v18}, Ljava/util/List;->size()I

    move-result v8

    if-eq v1, v8, :cond_75

    move-object/from16 v79, v3

    move-object/from16 v70, v5

    move-object/from16 v58, v6

    move-object/from16 v55, v9

    move/from16 v56, v10

    move-object/from16 v57, v12

    move-object/from16 v51, v13

    move/from16 v74, v14

    move-object v3, v15

    const/4 v6, 0x2

    move-object v5, v2

    goto/16 :goto_6a

    .line 682
    :cond_75
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface/range {v18 .. v18}, Ljava/util/List;->size()I

    move-result v8

    invoke-direct {v1, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 683
    .local v1, "parts":Ljava/util/ArrayList;
    const/4 v8, 0x0

    .line 684
    .local v8, "transientReadFailure":Z
    const/16 v39, 0x0

    .line 685
    .local v39, "structuralFailure":Z
    move-object/from16 v40, v18

    check-cast v40, Ljava/lang/Iterable;

    .local v40, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    const/16 v41, 0x0

    .line 2069
    .local v41, "$i$f$forEachIndexed":I
    const/16 v42, 0x0

    .line 2070
    .local v42, "index$iv":I
    invoke-interface/range {v40 .. v40}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v43

    :goto_58
    invoke-interface/range {v43 .. v43}, Ljava/util/Iterator;->hasNext()Z

    move-result v46

    if-eqz v46, :cond_8b

    invoke-interface/range {v43 .. v43}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v46

    .local v46, "item$iv":Ljava/lang/Object;
    add-int/lit8 v47, v42, 0x1

    .end local v42    # "index$iv":I
    .local v47, "index$iv":I
    if-gez v42, :cond_76

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_76
    move-object/from16 v51, v46

    check-cast v51, Ljava/lang/Number;

    move-object/from16 v55, v9

    .end local v9    # "$this$forEach$iv":Ljava/util/Map;
    .local v55, "$this$forEach$iv":Ljava/util/Map;
    invoke-virtual/range {v51 .. v51}, Ljava/lang/Number;->intValue()I

    move-result v9

    .local v9, "frameIndex":I
    .local v42, "index":I
    move/from16 v51, v42

    .end local v42    # "index":I
    .local v51, "index":I
    const/16 v42, 0x0

    .line 686
    .local v42, "$i$a$-forEachIndexed-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5$1":I
    move/from16 v56, v10

    .end local v10    # "$i$f$forEach":I
    .local v56, "$i$f$forEach":I
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getPartSpriteIndices()Ljava/util/List;

    move-result-object v10

    move-object/from16 v57, v12

    move/from16 v12, v51

    .end local v51    # "index":I
    .local v12, "index":I
    invoke-interface {v10, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    .line 687
    .local v10, "spriteIndex":I
    move-object/from16 v51, v13

    .end local v13    # "element$iv":Ljava/util/Map$Entry;
    .local v51, "element$iv":Ljava/util/Map$Entry;
    move-object v13, v6

    check-cast v13, Ljava/util/Map;

    move-object/from16 v58, v6

    .end local v6    # "pointers":Ljava/util/HashMap;
    .local v58, "pointers":Ljava/util/HashMap;
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v13, v6}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;

    .line 688
    .local v6, "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    invoke-direct {v13, v10, v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;-><init>(II)V

    .line 689
    .local v13, "frameKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    invoke-interface {v5, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v61

    move-object/from16 v70, v5

    .end local v5    # "frameAddresses":Ljava/util/Map;
    .local v70, "frameAddresses":Ljava/util/Map;
    move-object/from16 v5, v61

    check-cast v5, Ljava/lang/Long;

    .line 690
    .local v5, "frameAddress":Ljava/lang/Long;
    if-nez v5, :cond_77

    .line 691
    const/16 v39, 0x1

    .line 692
    move-object/from16 v81, v2

    move-object/from16 v79, v3

    move/from16 v74, v14

    move-object/from16 v78, v15

    goto/16 :goto_66

    .line 695
    :cond_77
    nop

    .line 694
    invoke-interface {v11, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v61

    check-cast v61, [B

    .line 695
    if-eqz v61, :cond_79

    .line 694
    nop

    .line 695
    move-object/from16 v62, v61

    .line 1694
    .local v62, "it":[B
    const/16 v63, 0x0

    .line 695
    .local v63, "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5$1$frame$1":I
    move-object/from16 v71, v5

    move/from16 v72, v9

    move-object/from16 v5, v62

    .end local v9    # "frameIndex":I
    .end local v62    # "it":[B
    .local v5, "it":[B
    .local v71, "frameAddress":Ljava/lang/Long;
    .local v72, "frameIndex":I
    array-length v9, v5

    const/4 v5, 0x4

    .end local v5    # "it":[B
    .restart local v62    # "it":[B
    if-lt v9, v5, :cond_78

    const/4 v5, 0x1

    goto :goto_59

    :cond_78
    const/4 v5, 0x0

    .end local v62    # "it":[B
    .end local v63    # "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5$1$frame$1":I
    :goto_59
    if-eqz v5, :cond_7a

    goto :goto_5a

    .end local v71    # "frameAddress":Ljava/lang/Long;
    .end local v72    # "frameIndex":I
    .local v5, "frameAddress":Ljava/lang/Long;
    .restart local v9    # "frameIndex":I
    :cond_79
    move-object/from16 v71, v5

    move/from16 v72, v9

    .end local v5    # "frameAddress":Ljava/lang/Long;
    .end local v9    # "frameIndex":I
    .restart local v71    # "frameAddress":Ljava/lang/Long;
    .restart local v72    # "frameIndex":I
    :cond_7a
    const/16 v61, 0x0

    .line 694
    :goto_5a
    move-object/from16 v5, v61

    .line 696
    .local v5, "frame":[B
    if-nez v5, :cond_7b

    .line 697
    const/4 v8, 0x1

    .line 698
    move-object/from16 v81, v2

    move-object/from16 v79, v3

    move/from16 v74, v14

    move-object/from16 v78, v15

    goto/16 :goto_66

    .line 700
    :cond_7b
    move/from16 v73, v10

    const/4 v9, 0x0

    .end local v10    # "spriteIndex":I
    .local v73, "spriteIndex":I
    aget-byte v10, v5, v9

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v9

    .line 701
    .local v9, "tileCount":I
    move/from16 v74, v14

    const/4 v10, 0x2

    .end local v14    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    .local v74, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    invoke-direct {v0, v5, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v14

    .line 702
    .local v14, "firstTile":I
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;->getGraphics()J

    move-result-wide v61

    move-object/from16 v75, v5

    move-object v10, v6

    .end local v5    # "frame":[B
    .end local v6    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .local v10, "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .local v75, "frame":[B
    int-to-long v5, v14

    const-wide/16 v63, 0x20

    mul-long v5, v5, v63

    add-long v5, v61, v5

    .line 703
    .local v5, "graphicsAddress":J
    move-object/from16 v76, v10

    .end local v10    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .local v76, "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    mul-int/lit8 v10, v9, 0x20

    .line 704
    .local v10, "graphicsSize":I
    move/from16 v77, v14

    const/4 v14, 0x1

    .end local v14    # "firstTile":I
    .local v77, "firstTile":I
    if-gt v14, v9, :cond_7c

    const/16 v14, 0x81

    if-ge v9, v14, :cond_7c

    const/4 v14, 0x1

    goto :goto_5b

    :cond_7c
    const/4 v14, 0x0

    :goto_5b
    if-eqz v14, :cond_8a

    sget-object v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v14}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v61

    invoke-virtual {v14}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v63

    cmp-long v14, v5, v63

    if-gtz v14, :cond_7d

    cmp-long v14, v61, v5

    if-gtz v14, :cond_7d

    const/4 v14, 0x1

    goto :goto_5c

    :cond_7d
    const/4 v14, 0x0

    :goto_5c
    if-eqz v14, :cond_8a

    .line 705
    sget-object v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v14}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v61

    invoke-virtual {v14}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v63

    move-object/from16 v78, v15

    .end local v15    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v78, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    int-to-long v14, v10

    add-long/2addr v14, v5

    sub-long v14, v14, v44

    cmp-long v61, v61, v14

    if-gtz v61, :cond_7e

    cmp-long v14, v14, v63

    if-gtz v14, :cond_7e

    const/4 v14, 0x1

    goto :goto_5d

    :cond_7e
    const/4 v14, 0x0

    :goto_5d
    if-nez v14, :cond_7f

    move-object/from16 v81, v2

    move-object/from16 v79, v3

    move/from16 v80, v9

    goto/16 :goto_65

    .line 709
    :cond_7f
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getLivePaletteBanks()Ljava/util/Map;

    move-result-object v14

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v14, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    .line 710
    .local v14, "livePaletteBank":Ljava/lang/Integer;
    if-nez v14, :cond_89

    .line 711
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;->getPaletteIds()Ljava/util/List;

    move-result-object v15

    invoke-interface {v15, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v15

    .line 712
    .local v15, "paletteId":I
    move-object/from16 v79, v3

    .end local v3    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .local v79, "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move/from16 v80, v9

    move-object/from16 v9, v50

    .end local v50    # "paletteTableAddresses":Ljava/util/Map;
    .local v9, "paletteTableAddresses":Ljava/util/Map;
    .local v80, "tileCount":I
    invoke-interface {v9, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    .line 713
    .local v3, "tableAddress":Ljava/lang/Long;
    nop

    .line 714
    nop

    .line 713
    if-eqz v3, :cond_83

    move-object/from16 v50, v3

    check-cast v50, Ljava/lang/Number;

    invoke-virtual/range {v50 .. v50}, Ljava/lang/Number;->longValue()J

    move-result-wide v61

    .line 1694
    .local v61, "it":J
    const/16 v50, 0x0

    .line 713
    .local v50, "$i$a$-let-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5$1$paletteAddress$entry$1":I
    move-object/from16 v63, v3

    .end local v3    # "tableAddress":Ljava/lang/Long;
    .local v63, "tableAddress":Ljava/lang/Long;
    invoke-static/range {v61 .. v62}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v11, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 714
    .end local v50    # "$i$a$-let-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5$1$paletteAddress$entry$1":I
    .end local v61    # "it":J
    if-eqz v3, :cond_82

    .line 713
    nop

    .line 714
    move-object/from16 v50, v3

    .line 1694
    .local v50, "it":[B
    const/16 v61, 0x0

    .line 714
    .local v61, "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5$1$paletteAddress$entry$2":I
    move-object/from16 v62, v3

    move-object/from16 v50, v9

    .end local v9    # "paletteTableAddresses":Ljava/util/Map;
    .local v3, "it":[B
    .local v50, "paletteTableAddresses":Ljava/util/Map;
    array-length v9, v3

    move-object/from16 v64, v3

    const/4 v3, 0x4

    .end local v3    # "it":[B
    .local v64, "it":[B
    if-lt v9, v3, :cond_80

    const/4 v9, 0x1

    goto :goto_5e

    :cond_80
    const/4 v9, 0x0

    .end local v61    # "$i$a$-takeIf-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5$1$paletteAddress$entry$2":I
    .end local v64    # "it":[B
    :goto_5e
    if-eqz v9, :cond_81

    goto :goto_60

    :cond_81
    const/16 v62, 0x0

    goto :goto_60

    .end local v50    # "paletteTableAddresses":Ljava/util/Map;
    .restart local v9    # "paletteTableAddresses":Ljava/util/Map;
    :cond_82
    move-object/from16 v50, v9

    const/4 v3, 0x4

    .end local v9    # "paletteTableAddresses":Ljava/util/Map;
    .restart local v50    # "paletteTableAddresses":Ljava/util/Map;
    goto :goto_5f

    .line 713
    .end local v50    # "paletteTableAddresses":Ljava/util/Map;
    .end local v63    # "tableAddress":Ljava/lang/Long;
    .local v3, "tableAddress":Ljava/lang/Long;
    .restart local v9    # "paletteTableAddresses":Ljava/util/Map;
    :cond_83
    move-object/from16 v63, v3

    move-object/from16 v50, v9

    const/4 v3, 0x4

    .end local v3    # "tableAddress":Ljava/lang/Long;
    .end local v9    # "paletteTableAddresses":Ljava/util/Map;
    .restart local v50    # "paletteTableAddresses":Ljava/util/Map;
    .restart local v63    # "tableAddress":Ljava/lang/Long;
    :goto_5f
    const/16 v62, 0x0

    :goto_60
    move-object/from16 v9, v62

    .line 715
    .local v9, "entry":[B
    if-nez v9, :cond_84

    .line 716
    const/4 v8, 0x1

    .line 717
    move-object/from16 v81, v2

    goto/16 :goto_66

    .line 719
    :cond_84
    const/4 v3, 0x0

    invoke-direct {v0, v9, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u32([BI)J

    move-result-wide v61

    const-wide/32 v64, 0xffffff

    and-long v61, v61, v64

    .line 720
    .local v61, "paletteOffset":J
    const-wide/32 v64, 0x85a2e80

    add-long v64, v61, v64

    .line 721
    .local v64, "address":J
    sget-object v19, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual/range {v19 .. v19}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v66

    invoke-virtual/range {v19 .. v19}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v68

    cmp-long v19, v64, v68

    if-gtz v19, :cond_85

    cmp-long v19, v66, v64

    if-gtz v19, :cond_85

    const/16 v19, 0x1

    goto :goto_61

    :cond_85
    move/from16 v19, v3

    :goto_61
    if-eqz v19, :cond_88

    sget-object v19, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual/range {v19 .. v19}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v66

    invoke-virtual/range {v19 .. v19}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v68

    const/16 v3, 0x1f

    move-object/from16 v81, v2

    .end local v2    # "animationReplies":Ljava/util/Map;
    .local v81, "animationReplies":Ljava/util/Map;
    int-to-long v2, v3

    add-long v2, v64, v2

    cmp-long v66, v66, v2

    if-gtz v66, :cond_86

    cmp-long v2, v2, v68

    if-gtz v2, :cond_86

    const/4 v2, 0x1

    goto :goto_62

    :cond_86
    const/4 v2, 0x0

    :goto_62
    if-nez v2, :cond_87

    goto :goto_63

    .line 725
    :cond_87
    nop

    .end local v9    # "entry":[B
    .end local v15    # "paletteId":I
    .end local v61    # "paletteOffset":J
    .end local v63    # "tableAddress":Ljava/lang/Long;
    .end local v64    # "address":J
    invoke-static/range {v64 .. v65}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    move-object/from16 v68, v2

    goto :goto_64

    .line 721
    .end local v81    # "animationReplies":Ljava/util/Map;
    .restart local v2    # "animationReplies":Ljava/util/Map;
    .restart local v9    # "entry":[B
    .restart local v15    # "paletteId":I
    .restart local v61    # "paletteOffset":J
    .restart local v63    # "tableAddress":Ljava/lang/Long;
    .restart local v64    # "address":J
    :cond_88
    move-object/from16 v81, v2

    .line 722
    .end local v2    # "animationReplies":Ljava/util/Map;
    .restart local v81    # "animationReplies":Ljava/util/Map;
    :goto_63
    const/4 v2, 0x1

    .line 723
    .end local v39    # "structuralFailure":Z
    .local v2, "structuralFailure":Z
    move/from16 v39, v2

    goto :goto_66

    .line 727
    .end local v15    # "paletteId":I
    .end local v61    # "paletteOffset":J
    .end local v63    # "tableAddress":Ljava/lang/Long;
    .end local v64    # "address":J
    .end local v79    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v80    # "tileCount":I
    .end local v81    # "animationReplies":Ljava/util/Map;
    .local v2, "animationReplies":Ljava/util/Map;
    .local v3, "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .local v9, "tileCount":I
    .restart local v39    # "structuralFailure":Z
    :cond_89
    move-object/from16 v81, v2

    move-object/from16 v79, v3

    move/from16 v80, v9

    .end local v2    # "animationReplies":Ljava/util/Map;
    .end local v3    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v9    # "tileCount":I
    .restart local v79    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .restart local v80    # "tileCount":I
    .restart local v81    # "animationReplies":Ljava/util/Map;
    const/16 v68, 0x0

    .line 710
    :goto_64
    nop

    .line 729
    .local v68, "paletteAddress":Ljava/lang/Long;
    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;

    .line 730
    nop

    .line 731
    nop

    .line 732
    nop

    .line 733
    invoke-interface {v7, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lkotlin/Pair;

    invoke-virtual {v9}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v66

    .line 734
    invoke-interface {v7, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lkotlin/Pair;

    invoke-virtual {v9}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v67

    .line 735
    nop

    .line 736
    nop

    .line 729
    move-object/from16 v61, v3

    move-object/from16 v62, v13

    move-wide/from16 v63, v5

    move/from16 v65, v10

    move-object/from16 v69, v14

    invoke-direct/range {v61 .. v69}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositePartSource;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;JIIILjava/lang/Long;Ljava/lang/Integer;)V

    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 738
    goto :goto_66

    .line 704
    .end local v14    # "livePaletteBank":Ljava/lang/Integer;
    .end local v68    # "paletteAddress":Ljava/lang/Long;
    .end local v78    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v79    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v80    # "tileCount":I
    .end local v81    # "animationReplies":Ljava/util/Map;
    .restart local v2    # "animationReplies":Ljava/util/Map;
    .restart local v3    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .restart local v9    # "tileCount":I
    .local v15, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    :cond_8a
    move-object/from16 v81, v2

    move-object/from16 v79, v3

    move/from16 v80, v9

    move-object/from16 v78, v15

    .line 706
    .end local v2    # "animationReplies":Ljava/util/Map;
    .end local v3    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v9    # "tileCount":I
    .end local v15    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v78    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v79    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .restart local v80    # "tileCount":I
    .restart local v81    # "animationReplies":Ljava/util/Map;
    :goto_65
    const/4 v2, 0x1

    .line 707
    .end local v39    # "structuralFailure":Z
    .local v2, "structuralFailure":Z
    move/from16 v39, v2

    .line 2070
    .end local v2    # "structuralFailure":Z
    .end local v5    # "graphicsAddress":J
    .end local v10    # "graphicsSize":I
    .end local v12    # "index":I
    .end local v13    # "frameKey":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    .end local v42    # "$i$a$-forEachIndexed-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5$1":I
    .end local v71    # "frameAddress":Ljava/lang/Long;
    .end local v72    # "frameIndex":I
    .end local v73    # "spriteIndex":I
    .end local v75    # "frame":[B
    .end local v76    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .end local v77    # "firstTile":I
    .end local v80    # "tileCount":I
    .restart local v39    # "structuralFailure":Z
    :goto_66
    move/from16 v42, v47

    move-object/from16 v13, v51

    move-object/from16 v9, v55

    move/from16 v10, v56

    move-object/from16 v12, v57

    move-object/from16 v6, v58

    move-object/from16 v5, v70

    move/from16 v14, v74

    move-object/from16 v15, v78

    move-object/from16 v3, v79

    move-object/from16 v2, v81

    .end local v46    # "item$iv":Ljava/lang/Object;
    goto/16 :goto_58

    .line 2071
    .end local v47    # "index$iv":I
    .end local v51    # "element$iv":Ljava/util/Map$Entry;
    .end local v55    # "$this$forEach$iv":Ljava/util/Map;
    .end local v56    # "$i$f$forEach":I
    .end local v58    # "pointers":Ljava/util/HashMap;
    .end local v70    # "frameAddresses":Ljava/util/Map;
    .end local v74    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    .end local v78    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v79    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v81    # "animationReplies":Ljava/util/Map;
    .local v2, "animationReplies":Ljava/util/Map;
    .restart local v3    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .local v5, "frameAddresses":Ljava/util/Map;
    .local v6, "pointers":Ljava/util/HashMap;
    .local v9, "$this$forEach$iv":Ljava/util/Map;
    .local v10, "$i$f$forEach":I
    .local v13, "element$iv":Ljava/util/Map$Entry;
    .local v14, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    .restart local v15    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v42, "index$iv":I
    :cond_8b
    move-object/from16 v81, v2

    move-object/from16 v79, v3

    move-object/from16 v70, v5

    move-object/from16 v58, v6

    move-object/from16 v55, v9

    move/from16 v56, v10

    move-object/from16 v57, v12

    move-object/from16 v51, v13

    move/from16 v74, v14

    move-object/from16 v78, v15

    .line 739
    .end local v2    # "animationReplies":Ljava/util/Map;
    .end local v3    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v5    # "frameAddresses":Ljava/util/Map;
    .end local v6    # "pointers":Ljava/util/HashMap;
    .end local v9    # "$this$forEach$iv":Ljava/util/Map;
    .end local v10    # "$i$f$forEach":I
    .end local v13    # "element$iv":Ljava/util/Map$Entry;
    .end local v14    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    .end local v15    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v40    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v41    # "$i$f$forEachIndexed":I
    .end local v42    # "index$iv":I
    .restart local v51    # "element$iv":Ljava/util/Map$Entry;
    .restart local v55    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v56    # "$i$f$forEach":I
    .restart local v58    # "pointers":Ljava/util/HashMap;
    .restart local v70    # "frameAddresses":Ljava/util/Map;
    .restart local v74    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    .restart local v78    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v79    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .restart local v81    # "animationReplies":Ljava/util/Map;
    if-nez v8, :cond_90

    .line 740
    if-nez v39, :cond_8f

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-interface/range {v18 .. v18}, Ljava/util/List;->size()I

    move-result v3

    if-eq v2, v3, :cond_8c

    move-object/from16 v3, v78

    move-object/from16 v5, v81

    const/4 v6, 0x2

    goto :goto_69

    .line 745
    :cond_8c
    move-object v2, v4

    check-cast v2, Ljava/util/Map;

    move-object/from16 v3, v78

    .end local v78    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v3, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    invoke-static {v2, v3}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v5, v81

    .end local v81    # "animationReplies":Ljava/util/Map;
    .local v5, "animationReplies":Ljava/util/Map;
    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v2, [B

    const/4 v6, 0x2

    aget-byte v2, v2, v6

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v2

    .line 746
    .local v2, "frameSettings":I
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticCompositeNpcSources:Ljava/util/Map;

    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;

    .line 747
    move-object v12, v1

    check-cast v12, Ljava/util/List;

    .line 748
    and-int/lit8 v13, v2, 0x40

    if-eqz v13, :cond_8d

    const/4 v13, 0x1

    goto :goto_67

    :cond_8d
    const/4 v13, 0x0

    .line 749
    :goto_67
    and-int/lit16 v14, v2, 0x80

    if-eqz v14, :cond_8e

    const/4 v14, 0x1

    goto :goto_68

    :cond_8e
    const/4 v14, 0x0

    .line 746
    :goto_68
    invoke-direct {v10, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeNpcSource;-><init>(Ljava/util/List;ZZ)V

    invoke-interface {v9, v3, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 751
    .end local v1    # "parts":Ljava/util/ArrayList;
    .end local v2    # "frameSettings":I
    .end local v7    # "offsets":Ljava/util/List;
    .end local v8    # "transientReadFailure":Z
    .end local v29    # "offsetAddress":J
    .end local v37    # "offsetBytes":[B
    .end local v39    # "structuralFailure":Z
    .end local v79    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    goto/16 :goto_6c

    .line 740
    .end local v3    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v5    # "animationReplies":Ljava/util/Map;
    .restart local v1    # "parts":Ljava/util/ArrayList;
    .restart local v7    # "offsets":Ljava/util/List;
    .restart local v8    # "transientReadFailure":Z
    .restart local v29    # "offsetAddress":J
    .restart local v37    # "offsetBytes":[B
    .restart local v39    # "structuralFailure":Z
    .restart local v78    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v79    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .restart local v81    # "animationReplies":Ljava/util/Map;
    :cond_8f
    move-object/from16 v3, v78

    move-object/from16 v5, v81

    const/4 v6, 0x2

    .line 741
    .end local v78    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v81    # "animationReplies":Ljava/util/Map;
    .restart local v3    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v5    # "animationReplies":Ljava/util/Map;
    :goto_69
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticCompositeNpcs:Ljava/util/Set;

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 742
    goto/16 :goto_6c

    .line 739
    .end local v3    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v5    # "animationReplies":Ljava/util/Map;
    .restart local v78    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v81    # "animationReplies":Ljava/util/Map;
    :cond_90
    move-object/from16 v3, v78

    move-object/from16 v5, v81

    const/4 v6, 0x2

    .end local v78    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v81    # "animationReplies":Ljava/util/Map;
    .restart local v3    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .restart local v5    # "animationReplies":Ljava/util/Map;
    goto/16 :goto_6c

    .line 677
    .end local v37    # "offsetBytes":[B
    .end local v38    # "offsetReplies":Ljava/util/Map;
    .end local v39    # "structuralFailure":Z
    .end local v51    # "element$iv":Ljava/util/Map$Entry;
    .end local v55    # "$this$forEach$iv":Ljava/util/Map;
    .end local v56    # "$i$f$forEach":I
    .end local v58    # "pointers":Ljava/util/HashMap;
    .end local v70    # "frameAddresses":Ljava/util/Map;
    .end local v74    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    .end local v79    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .local v1, "offsetBytes":[B
    .local v2, "animationReplies":Ljava/util/Map;
    .local v3, "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .local v5, "frameAddresses":Ljava/util/Map;
    .restart local v6    # "pointers":Ljava/util/HashMap;
    .local v8, "offsetReplies":Ljava/util/Map;
    .restart local v9    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v10    # "$i$f$forEach":I
    .restart local v13    # "element$iv":Ljava/util/Map$Entry;
    .restart local v14    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    .restart local v15    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    :cond_91
    move-object/from16 v37, v1

    move-object/from16 v79, v3

    move-object/from16 v70, v5

    move-object/from16 v58, v6

    move-object/from16 v38, v8

    move-object/from16 v55, v9

    move/from16 v56, v10

    move-object/from16 v57, v12

    move-object/from16 v51, v13

    move/from16 v74, v14

    move-object v3, v15

    const/4 v6, 0x2

    move-object v5, v2

    .line 678
    .end local v1    # "offsetBytes":[B
    .end local v2    # "animationReplies":Ljava/util/Map;
    .end local v6    # "pointers":Ljava/util/HashMap;
    .end local v8    # "offsetReplies":Ljava/util/Map;
    .end local v9    # "$this$forEach$iv":Ljava/util/Map;
    .end local v10    # "$i$f$forEach":I
    .end local v13    # "element$iv":Ljava/util/Map$Entry;
    .end local v14    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    .end local v15    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v3, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v5, "animationReplies":Ljava/util/Map;
    .restart local v37    # "offsetBytes":[B
    .restart local v38    # "offsetReplies":Ljava/util/Map;
    .restart local v51    # "element$iv":Ljava/util/Map$Entry;
    .restart local v55    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v56    # "$i$f$forEach":I
    .restart local v58    # "pointers":Ljava/util/HashMap;
    .restart local v70    # "frameAddresses":Ljava/util/Map;
    .restart local v74    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    .restart local v79    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    :goto_6a
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticCompositeNpcs:Ljava/util/Set;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 679
    goto :goto_6c

    .line 674
    .end local v36    # "offsetAddresses":Ljava/util/Map;
    .end local v37    # "offsetBytes":[B
    .end local v38    # "offsetReplies":Ljava/util/Map;
    .end local v51    # "element$iv":Ljava/util/Map$Entry;
    .end local v55    # "$this$forEach$iv":Ljava/util/Map;
    .end local v56    # "$i$f$forEach":I
    .end local v58    # "pointers":Ljava/util/HashMap;
    .end local v70    # "frameAddresses":Ljava/util/Map;
    .end local v74    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    .end local v79    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .restart local v2    # "animationReplies":Ljava/util/Map;
    .local v3, "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .local v5, "frameAddresses":Ljava/util/Map;
    .restart local v6    # "pointers":Ljava/util/HashMap;
    .local v7, "offsetAddresses":Ljava/util/Map;
    .restart local v8    # "offsetReplies":Ljava/util/Map;
    .restart local v9    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v10    # "$i$f$forEach":I
    .restart local v13    # "element$iv":Ljava/util/Map$Entry;
    .restart local v14    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    .restart local v15    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    :cond_92
    move-object/from16 v79, v3

    move-object/from16 v70, v5

    move-object/from16 v58, v6

    move-object/from16 v36, v7

    move-object/from16 v38, v8

    move-object/from16 v55, v9

    move/from16 v56, v10

    move-object/from16 v57, v12

    move-object/from16 v51, v13

    move/from16 v74, v14

    move-object v3, v15

    const/4 v6, 0x2

    move-object v5, v2

    .line 675
    .end local v2    # "animationReplies":Ljava/util/Map;
    .end local v6    # "pointers":Ljava/util/HashMap;
    .end local v7    # "offsetAddresses":Ljava/util/Map;
    .end local v8    # "offsetReplies":Ljava/util/Map;
    .end local v9    # "$this$forEach$iv":Ljava/util/Map;
    .end local v10    # "$i$f$forEach":I
    .end local v13    # "element$iv":Ljava/util/Map$Entry;
    .end local v14    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    .end local v15    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v3, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .local v5, "animationReplies":Ljava/util/Map;
    .restart local v36    # "offsetAddresses":Ljava/util/Map;
    .restart local v38    # "offsetReplies":Ljava/util/Map;
    .restart local v51    # "element$iv":Ljava/util/Map$Entry;
    .restart local v55    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v56    # "$i$f$forEach":I
    .restart local v58    # "pointers":Ljava/util/HashMap;
    .restart local v70    # "frameAddresses":Ljava/util/Map;
    .restart local v74    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    .restart local v79    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    :goto_6b
    goto :goto_6c

    .line 673
    .end local v29    # "offsetAddress":J
    .end local v33    # "validated":Ljava/util/LinkedHashMap;
    .end local v36    # "offsetAddresses":Ljava/util/Map;
    .end local v38    # "offsetReplies":Ljava/util/Map;
    .end local v51    # "element$iv":Ljava/util/Map$Entry;
    .end local v55    # "$this$forEach$iv":Ljava/util/Map;
    .end local v56    # "$i$f$forEach":I
    .end local v58    # "pointers":Ljava/util/HashMap;
    .end local v70    # "frameAddresses":Ljava/util/Map;
    .end local v74    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    .end local v79    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .local v1, "validated":Ljava/util/LinkedHashMap;
    .restart local v2    # "animationReplies":Ljava/util/Map;
    .local v3, "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .local v5, "frameAddresses":Ljava/util/Map;
    .restart local v6    # "pointers":Ljava/util/HashMap;
    .restart local v7    # "offsetAddresses":Ljava/util/Map;
    .restart local v8    # "offsetReplies":Ljava/util/Map;
    .restart local v9    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v10    # "$i$f$forEach":I
    .restart local v13    # "element$iv":Ljava/util/Map$Entry;
    .restart local v14    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    .restart local v15    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    :cond_93
    move-object/from16 v33, v1

    move-object/from16 v79, v3

    move-object/from16 v70, v5

    move-object/from16 v58, v6

    move-object/from16 v36, v7

    move-object/from16 v38, v8

    move-object/from16 v55, v9

    move/from16 v56, v10

    move-object/from16 v57, v12

    move-object/from16 v51, v13

    move/from16 v74, v14

    move-object v3, v15

    const/4 v6, 0x2

    move-object v5, v2

    .line 2068
    .end local v1    # "validated":Ljava/util/LinkedHashMap;
    .end local v2    # "animationReplies":Ljava/util/Map;
    .end local v3    # "recipe":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .end local v6    # "pointers":Ljava/util/HashMap;
    .end local v7    # "offsetAddresses":Ljava/util/Map;
    .end local v8    # "offsetReplies":Ljava/util/Map;
    .end local v9    # "$this$forEach$iv":Ljava/util/Map;
    .end local v10    # "$i$f$forEach":I
    .end local v13    # "element$iv":Ljava/util/Map$Entry;
    .end local v14    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticCompositeNpcSources$5":I
    .end local v15    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v18    # "indices":Ljava/util/List;
    .local v5, "animationReplies":Ljava/util/Map;
    .restart local v33    # "validated":Ljava/util/LinkedHashMap;
    .restart local v36    # "offsetAddresses":Ljava/util/Map;
    .restart local v38    # "offsetReplies":Ljava/util/Map;
    .restart local v51    # "element$iv":Ljava/util/Map$Entry;
    .restart local v55    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v56    # "$i$f$forEach":I
    .restart local v58    # "pointers":Ljava/util/HashMap;
    .restart local v70    # "frameAddresses":Ljava/util/Map;
    :goto_6c
    move-object v2, v5

    move-object/from16 v3, v27

    move-object/from16 v1, v33

    move-object/from16 v7, v36

    move-object/from16 v8, v38

    move-object/from16 v9, v55

    move/from16 v10, v56

    move-object/from16 v12, v57

    move-object/from16 v6, v58

    move-object/from16 v5, v70

    .end local v51    # "element$iv":Ljava/util/Map$Entry;
    goto/16 :goto_55

    .line 2072
    .end local v27    # "frameIndices":Ljava/util/LinkedHashMap;
    .end local v33    # "validated":Ljava/util/LinkedHashMap;
    .end local v36    # "offsetAddresses":Ljava/util/Map;
    .end local v38    # "offsetReplies":Ljava/util/Map;
    .end local v55    # "$this$forEach$iv":Ljava/util/Map;
    .end local v56    # "$i$f$forEach":I
    .end local v58    # "pointers":Ljava/util/HashMap;
    .end local v70    # "frameAddresses":Ljava/util/Map;
    .restart local v1    # "validated":Ljava/util/LinkedHashMap;
    .restart local v2    # "animationReplies":Ljava/util/Map;
    .local v3, "frameIndices":Ljava/util/LinkedHashMap;
    .local v5, "frameAddresses":Ljava/util/Map;
    .restart local v6    # "pointers":Ljava/util/HashMap;
    .restart local v7    # "offsetAddresses":Ljava/util/Map;
    .restart local v8    # "offsetReplies":Ljava/util/Map;
    .restart local v9    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v10    # "$i$f$forEach":I
    :cond_94
    nop

    .line 752
    .end local v9    # "$this$forEach$iv":Ljava/util/Map;
    .end local v10    # "$i$f$forEach":I
    return-void

    .line 646
    .end local v8    # "offsetReplies":Ljava/util/Map;
    .end local v23    # "structureRequests":Ljava/util/List;
    .end local v48    # "mappingAddresses":Ljava/util/Map;
    .end local v49    # "mappingReplies":Ljava/util/Map;
    .end local v50    # "paletteTableAddresses":Ljava/util/Map;
    .end local v52    # "firstLevelOffsets":Ljava/util/Map;
    .end local v53    # "offsetSprites":Ljava/util/List;
    .end local v54    # "offsetRoot":[B
    .end local v59    # "offsetDataBase":J
    .local v7, "paletteTableAddresses":Ljava/util/Map;
    .local v9, "offsetSprites":Ljava/util/List;
    .local v10, "structureRequests":Ljava/util/List;
    :cond_95
    move-object/from16 v33, v1

    move-object/from16 v27, v3

    move-object/from16 v70, v5

    move-object/from16 v58, v6

    move-object/from16 v50, v7

    move-object/from16 v53, v9

    move-object/from16 v23, v10

    move-object v5, v2

    .end local v1    # "validated":Ljava/util/LinkedHashMap;
    .end local v2    # "animationReplies":Ljava/util/Map;
    .end local v3    # "frameIndices":Ljava/util/LinkedHashMap;
    .end local v6    # "pointers":Ljava/util/HashMap;
    .end local v7    # "paletteTableAddresses":Ljava/util/Map;
    .end local v9    # "offsetSprites":Ljava/util/List;
    .end local v10    # "structureRequests":Ljava/util/List;
    .local v5, "animationReplies":Ljava/util/Map;
    .restart local v23    # "structureRequests":Ljava/util/List;
    .restart local v27    # "frameIndices":Ljava/util/LinkedHashMap;
    .restart local v33    # "validated":Ljava/util/LinkedHashMap;
    .restart local v50    # "paletteTableAddresses":Ljava/util/Map;
    .restart local v53    # "offsetSprites":Ljava/util/List;
    .restart local v58    # "pointers":Ljava/util/HashMap;
    .restart local v70    # "frameAddresses":Ljava/util/Map;
    :goto_6d
    return-void
.end method

.method private final resolveStaticNpcSources(Ljava/util/List;)V
    .locals 55
    .param p1, "keys"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;",
            ">;)V"
        }
    .end annotation

    .line 845
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 2073
    .local v2, "$i$f$filter":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 2074
    .local v5, "$i$f$filterTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv$iv":Ljava/lang/Object;
    move-object v10, v7

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    const/4 v11, 0x0

    .line 845
    .local v11, "$i$a$-filter-MinishCapActorSpriteReader$resolveStaticNpcSources$unresolved$1":I
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticNpcSources:Ljava/util/Map;

    invoke-interface {v12, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticNpcs:Ljava/util/Set;

    invoke-interface {v12, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1

    const/4 v8, 0x1

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    .line 2074
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v11    # "$i$a$-filter-MinishCapActorSpriteReader$resolveStaticNpcSources$unresolved$1":I
    :goto_1
    if-eqz v8, :cond_0

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2075
    .end local v7    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterTo":I
    check-cast v3, Ljava/util/List;

    .line 2073
    nop

    .line 845
    .end local v1    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$filter":I
    move-object v1, v3

    .line 846
    .local v1, "unresolved":Ljava/util/List;
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    return-void

    .line 848
    :cond_3
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$associateWith$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 2076
    .local v3, "$i$f$associateWith":I
    new-instance v4, Ljava/util/LinkedHashMap;

    const/16 v5, 0xa

    invoke-static {v2, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-static {v6}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v6

    const/16 v7, 0x10

    invoke-static {v6, v7}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v6

    invoke-direct {v4, v6}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 2077
    .local v4, "result$iv":Ljava/util/LinkedHashMap;
    move-object v6, v2

    .local v6, "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 2078
    .local v10, "$i$f$associateWithTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    const/16 v13, 0x8

    if-eqz v12, :cond_4

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 2079
    .local v12, "element$iv$iv":Ljava/lang/Object;
    move-object v14, v4

    check-cast v14, Ljava/util/Map;

    move-object v15, v12

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v15, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    const/16 v16, 0x0

    .line 848
    .local v16, "$i$a$-associateWith-MinishCapActorSpriteReader$resolveStaticNpcSources$baseAddresses$1":I
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getId()I

    move-result v17

    mul-int/lit8 v13, v17, 0x8

    int-to-long v7, v13

    const-wide/32 v19, 0x8114ae4

    add-long v7, v7, v19

    .end local v15    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v16    # "$i$a$-associateWith-MinishCapActorSpriteReader$resolveStaticNpcSources$baseAddresses$1":I
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 2079
    invoke-interface {v14, v12, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v7, 0x10

    goto :goto_2

    .line 2081
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    :cond_4
    move-object v6, v4

    check-cast v6, Ljava/util/Map;

    .line 2077
    .end local v6    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$associateWithTo":I
    nop

    .line 848
    .end local v2    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$associateWith":I
    .end local v4    # "result$iv":Ljava/util/LinkedHashMap;
    move-object v2, v6

    .line 849
    .local v2, "baseAddresses":Ljava/util/Map;
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 2082
    .local v6, "$i$f$map":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v4, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v4

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 2083
    .local v10, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 2084
    .local v12, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v12

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->longValue()J

    move-result-wide v14

    .local v14, "it":J
    const/16 v16, 0x0

    .line 849
    .local v16, "$i$a$-map-MinishCapActorSpriteReader$resolveStaticNpcSources$baseReplies$1":I
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v5, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    .line 2084
    .end local v14    # "it":J
    .end local v16    # "$i$a$-map-MinishCapActorSpriteReader$resolveStaticNpcSources$baseReplies$1":I
    invoke-interface {v7, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/16 v5, 0xa

    goto :goto_3

    .line 2085
    .end local v12    # "item$iv$iv":Ljava/lang/Object;
    :cond_5
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapTo":I
    move-object/from16 v20, v7

    check-cast v20, Ljava/util/List;

    .line 2082
    nop

    .line 849
    .end local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    const/16 v23, 0x2

    const/16 v24, 0x0

    const-wide/16 v21, 0x0

    move-object/from16 v19, v3

    invoke-static/range {v19 .. v24}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    .line 850
    .local v3, "baseReplies":Ljava/util/Map;
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 851
    .local v4, "definitionAddresses":Ljava/util/LinkedHashMap;
    move-object v5, v1

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 2086
    .local v6, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_d

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v11, v8

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v11, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    const/4 v12, 0x0

    .line 852
    .local v12, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticNpcSources$1":I
    invoke-static {v2, v11}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->longValue()J

    move-result-wide v14

    .line 853
    .local v14, "address":J
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v3, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    .line 854
    .local v10, "bytes":[B
    if-eqz v10, :cond_c

    array-length v9, v10

    if-ge v9, v13, :cond_6

    move-object/from16 v21, v1

    move-object/from16 v23, v5

    move/from16 v24, v6

    goto/16 :goto_9

    .line 858
    :cond_6
    const/4 v9, 0x0

    aget-byte v13, v10, v9

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v9

    and-int/lit8 v9, v9, 0x3

    .line 859
    .local v9, "definitionType":I
    const/4 v13, 0x2

    if-ne v9, v13, :cond_9

    .line 860
    const/4 v13, 0x4

    invoke-direct {v0, v10, v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u32([BI)J

    move-result-wide v21

    .line 861
    .local v21, "forms":J
    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v13}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v23

    invoke-virtual {v13}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v27

    cmp-long v13, v21, v27

    if-gtz v13, :cond_7

    cmp-long v13, v23, v21

    if-gtz v13, :cond_7

    const/4 v13, 0x1

    goto :goto_5

    :cond_7
    const/4 v13, 0x0

    :goto_5
    if-nez v13, :cond_8

    .line 862
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticNpcs:Ljava/util/Set;

    check-cast v13, Ljava/util/Collection;

    invoke-interface {v13, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 863
    move-object/from16 v21, v1

    move-object/from16 v23, v5

    move/from16 v24, v6

    goto :goto_a

    .line 865
    :cond_8
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getType()I

    move-result v13

    const/16 v16, 0x8

    mul-int/lit8 v13, v13, 0x8

    move-object/from16 v23, v5

    move/from16 v24, v6

    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach":I
    .local v23, "$this$forEach$iv":Ljava/lang/Iterable;
    .local v24, "$i$f$forEach":I
    int-to-long v5, v13

    add-long v21, v21, v5

    .end local v21    # "forms":J
    goto :goto_6

    .line 867
    .end local v23    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v24    # "$i$f$forEach":I
    .restart local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$forEach":I
    :cond_9
    move-object/from16 v23, v5

    move/from16 v24, v6

    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach":I
    .restart local v23    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v24    # "$i$f$forEach":I
    move-wide/from16 v21, v14

    .line 859
    :goto_6
    move-wide/from16 v5, v21

    .line 869
    .local v5, "resolvedAddress":J
    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v13}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v21

    invoke-virtual {v13}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v27

    cmp-long v13, v5, v27

    if-gtz v13, :cond_a

    cmp-long v13, v21, v5

    if-gtz v13, :cond_a

    const/4 v13, 0x1

    goto :goto_7

    :cond_a
    const/4 v13, 0x0

    :goto_7
    if-eqz v13, :cond_b

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    move-object/from16 v21, v1

    .end local v1    # "unresolved":Ljava/util/List;
    .local v21, "unresolved":Ljava/util/List;
    move-object v1, v4

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1, v11, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 870
    .end local v21    # "unresolved":Ljava/util/List;
    .restart local v1    # "unresolved":Ljava/util/List;
    :cond_b
    move-object/from16 v21, v1

    .end local v1    # "unresolved":Ljava/util/List;
    .restart local v21    # "unresolved":Ljava/util/List;
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticNpcs:Ljava/util/Set;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 871
    :goto_8
    goto :goto_a

    .line 854
    .end local v9    # "definitionType":I
    .end local v21    # "unresolved":Ljava/util/List;
    .end local v23    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v24    # "$i$f$forEach":I
    .restart local v1    # "unresolved":Ljava/util/List;
    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$forEach":I
    :cond_c
    move-object/from16 v21, v1

    move-object/from16 v23, v5

    move/from16 v24, v6

    .line 855
    .end local v1    # "unresolved":Ljava/util/List;
    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach":I
    .restart local v21    # "unresolved":Ljava/util/List;
    .restart local v23    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v24    # "$i$f$forEach":I
    :goto_9
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticNpcs:Ljava/util/Set;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 856
    nop

    .line 2086
    .end local v10    # "bytes":[B
    .end local v11    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticNpcSources$1":I
    .end local v14    # "address":J
    :goto_a
    move-object/from16 v1, v21

    move-object/from16 v5, v23

    move/from16 v6, v24

    const/16 v13, 0x8

    .end local v8    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_4

    .line 2087
    .end local v21    # "unresolved":Ljava/util/List;
    .end local v23    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v24    # "$i$f$forEach":I
    .restart local v1    # "unresolved":Ljava/util/List;
    .restart local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$forEach":I
    :cond_d
    move-object/from16 v21, v1

    move-object/from16 v23, v5

    move/from16 v24, v6

    .line 873
    .end local v1    # "unresolved":Ljava/util/List;
    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach":I
    .restart local v21    # "unresolved":Ljava/util/List;
    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    const-string v5, "<get-values>(...)"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 874
    nop

    .local v1, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 2088
    .local v6, "$i$f$filter":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .restart local v7    # "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v1

    .local v8, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 2089
    .local v9, "$i$f$filterTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_e
    :goto_b
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_f

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/lang/Long;

    .local v12, "it":Ljava/lang/Long;
    const/4 v13, 0x0

    .line 874
    .local v13, "$i$a$-filter-MinishCapActorSpriteReader$resolveStaticNpcSources$indirectRequests$1":I
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v14

    invoke-interface {v14, v12}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v14

    .line 2089
    .end local v12    # "it":Ljava/lang/Long;
    .end local v13    # "$i$a$-filter-MinishCapActorSpriteReader$resolveStaticNpcSources$indirectRequests$1":I
    if-nez v14, :cond_e

    invoke-interface {v7, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 2090
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    :cond_f
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$filterTo":I
    check-cast v7, Ljava/util/List;

    .line 2088
    nop

    .end local v1    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filter":I
    check-cast v7, Ljava/lang/Iterable;

    .line 875
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 876
    nop

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 2091
    .local v6, "$i$f$map":I
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v1, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .restart local v7    # "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v1

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 2092
    .local v9, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_c
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_10

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 2093
    .local v11, "item$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/lang/Long;

    .restart local v12    # "it":Ljava/lang/Long;
    const/4 v13, 0x0

    .line 876
    .local v13, "$i$a$-map-MinishCapActorSpriteReader$resolveStaticNpcSources$indirectRequests$2":I
    const/16 v14, 0x8

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v12, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    .line 2093
    .end local v12    # "it":Ljava/lang/Long;
    .end local v13    # "$i$a$-map-MinishCapActorSpriteReader$resolveStaticNpcSources$indirectRequests$2":I
    invoke-interface {v7, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 2094
    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    :cond_10
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    move-object/from16 v28, v7

    check-cast v28, Ljava/util/List;

    .line 2091
    nop

    .line 876
    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    nop

    .line 873
    nop

    .line 877
    .local v28, "indirectRequests":Ljava/util/List;
    invoke-interface/range {v28 .. v28}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    goto :goto_d

    .line 878
    :cond_11
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v31, 0x2

    const/16 v32, 0x0

    const-wide/16 v29, 0x0

    move-object/from16 v27, v1

    invoke-static/range {v27 .. v32}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    .line 877
    :goto_d
    nop

    .line 879
    .local v1, "definitionReplies":Ljava/util/Map;
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    .line 880
    .local v6, "definitions":Ljava/util/LinkedHashMap;
    move-object v7, v4

    check-cast v7, Ljava/util/Map;

    .local v7, "$this$forEach$iv":Ljava/util/Map;
    const/4 v8, 0x0

    .line 2095
    .local v8, "$i$f$forEach":I
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_e
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_19

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    .local v10, "element$iv":Ljava/util/Map$Entry;
    const/4 v12, 0x0

    .line 880
    .local v12, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticNpcSources$2":I
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v13, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->longValue()J

    move-result-wide v14

    .line 881
    .restart local v14    # "address":J
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v3, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    if-nez v11, :cond_12

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v1, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    .line 882
    .local v11, "bytes":[B
    :cond_12
    if-eqz v11, :cond_18

    move-object/from16 v23, v1

    .end local v1    # "definitionReplies":Ljava/util/Map;
    .local v23, "definitionReplies":Ljava/util/Map;
    array-length v1, v11

    move-object/from16 v24, v2

    const/16 v2, 0x8

    .end local v2    # "baseAddresses":Ljava/util/Map;
    .local v24, "baseAddresses":Ljava/util/Map;
    if-lt v1, v2, :cond_17

    const/4 v1, 0x0

    aget-byte v2, v11, v1

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v1

    and-int/lit8 v1, v1, 0x3

    if-nez v1, :cond_13

    move-object/from16 v27, v3

    move-object/from16 v29, v4

    goto :goto_11

    .line 886
    :cond_13
    const/4 v1, 0x6

    invoke-direct {v0, v11, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0x3ff

    .line 887
    .local v1, "spriteIndex":I
    move-object/from16 v27, v3

    const/4 v2, 0x4

    .end local v3    # "baseReplies":Ljava/util/Map;
    .local v27, "baseReplies":Ljava/util/Map;
    invoke-direct {v0, v11, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v3

    and-int/lit16 v2, v3, 0x3ff

    .line 888
    .local v2, "paletteId":I
    const/4 v3, 0x1

    if-gt v3, v1, :cond_14

    const/16 v3, 0x400

    if-ge v1, v3, :cond_14

    const/4 v3, 0x1

    goto :goto_f

    :cond_14
    const/4 v3, 0x0

    :goto_f
    if-eqz v3, :cond_16

    const/16 v3, 0x16

    if-ge v2, v3, :cond_15

    move-object/from16 v29, v4

    goto :goto_10

    .line 892
    :cond_15
    move-object v3, v6

    check-cast v3, Ljava/util/Map;

    move-object/from16 v29, v4

    .end local v4    # "definitionAddresses":Ljava/util/LinkedHashMap;
    .local v29, "definitionAddresses":Ljava/util/LinkedHashMap;
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;

    invoke-direct {v4, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;-><init>(II)V

    invoke-interface {v3, v13, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 893
    .end local v1    # "spriteIndex":I
    .end local v2    # "paletteId":I
    .end local v11    # "bytes":[B
    goto :goto_12

    .line 888
    .end local v29    # "definitionAddresses":Ljava/util/LinkedHashMap;
    .restart local v1    # "spriteIndex":I
    .restart local v2    # "paletteId":I
    .restart local v4    # "definitionAddresses":Ljava/util/LinkedHashMap;
    .restart local v11    # "bytes":[B
    :cond_16
    move-object/from16 v29, v4

    .line 889
    .end local v4    # "definitionAddresses":Ljava/util/LinkedHashMap;
    .restart local v29    # "definitionAddresses":Ljava/util/LinkedHashMap;
    :goto_10
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticNpcs:Ljava/util/Set;

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 890
    goto :goto_12

    .line 882
    .end local v1    # "spriteIndex":I
    .end local v2    # "paletteId":I
    .end local v27    # "baseReplies":Ljava/util/Map;
    .end local v29    # "definitionAddresses":Ljava/util/LinkedHashMap;
    .restart local v3    # "baseReplies":Ljava/util/Map;
    .restart local v4    # "definitionAddresses":Ljava/util/LinkedHashMap;
    :cond_17
    move-object/from16 v27, v3

    move-object/from16 v29, v4

    .end local v3    # "baseReplies":Ljava/util/Map;
    .end local v4    # "definitionAddresses":Ljava/util/LinkedHashMap;
    .restart local v27    # "baseReplies":Ljava/util/Map;
    .restart local v29    # "definitionAddresses":Ljava/util/LinkedHashMap;
    goto :goto_11

    .end local v23    # "definitionReplies":Ljava/util/Map;
    .end local v24    # "baseAddresses":Ljava/util/Map;
    .end local v27    # "baseReplies":Ljava/util/Map;
    .end local v29    # "definitionAddresses":Ljava/util/LinkedHashMap;
    .local v1, "definitionReplies":Ljava/util/Map;
    .local v2, "baseAddresses":Ljava/util/Map;
    .restart local v3    # "baseReplies":Ljava/util/Map;
    .restart local v4    # "definitionAddresses":Ljava/util/LinkedHashMap;
    :cond_18
    move-object/from16 v23, v1

    move-object/from16 v24, v2

    move-object/from16 v27, v3

    move-object/from16 v29, v4

    .line 883
    .end local v1    # "definitionReplies":Ljava/util/Map;
    .end local v2    # "baseAddresses":Ljava/util/Map;
    .end local v3    # "baseReplies":Ljava/util/Map;
    .end local v4    # "definitionAddresses":Ljava/util/LinkedHashMap;
    .restart local v23    # "definitionReplies":Ljava/util/Map;
    .restart local v24    # "baseAddresses":Ljava/util/Map;
    .restart local v27    # "baseReplies":Ljava/util/Map;
    .restart local v29    # "definitionAddresses":Ljava/util/LinkedHashMap;
    :goto_11
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticNpcs:Ljava/util/Set;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 884
    nop

    .line 2095
    .end local v11    # "bytes":[B
    .end local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticNpcSources$2":I
    .end local v13    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v14    # "address":J
    :goto_12
    move-object/from16 v1, v23

    move-object/from16 v2, v24

    move-object/from16 v3, v27

    move-object/from16 v4, v29

    .end local v10    # "element$iv":Ljava/util/Map$Entry;
    goto/16 :goto_e

    .line 2096
    .end local v23    # "definitionReplies":Ljava/util/Map;
    .end local v24    # "baseAddresses":Ljava/util/Map;
    .end local v27    # "baseReplies":Ljava/util/Map;
    .end local v29    # "definitionAddresses":Ljava/util/LinkedHashMap;
    .restart local v1    # "definitionReplies":Ljava/util/Map;
    .restart local v2    # "baseAddresses":Ljava/util/Map;
    .restart local v3    # "baseReplies":Ljava/util/Map;
    .restart local v4    # "definitionAddresses":Ljava/util/LinkedHashMap;
    :cond_19
    move-object/from16 v23, v1

    move-object/from16 v24, v2

    move-object/from16 v27, v3

    move-object/from16 v29, v4

    .line 894
    .end local v1    # "definitionReplies":Ljava/util/Map;
    .end local v2    # "baseAddresses":Ljava/util/Map;
    .end local v3    # "baseReplies":Ljava/util/Map;
    .end local v4    # "definitionAddresses":Ljava/util/LinkedHashMap;
    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .end local v8    # "$i$f$forEach":I
    .restart local v23    # "definitionReplies":Ljava/util/Map;
    .restart local v24    # "baseAddresses":Ljava/util/Map;
    .restart local v27    # "baseReplies":Ljava/util/Map;
    .restart local v29    # "definitionAddresses":Ljava/util/LinkedHashMap;
    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1a

    return-void

    .line 896
    :cond_1a
    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$associate$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 2097
    .local v2, "$i$f$associate":I
    const/16 v3, 0xa

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-static {v4}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    .line 2098
    .local v3, "capacity$iv":I
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v3}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v4, Ljava/util/Map;

    .local v4, "destination$iv$iv":Ljava/util/Map;
    move-object v7, v1

    .local v7, "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 2099
    .local v8, "$i$f$associateTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_13
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1b

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 2100
    .local v10, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;

    .local v11, "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;
    const/4 v12, 0x0

    .line 897
    .local v12, "$i$a$-associate-MinishCapActorSpriteReader$resolveStaticNpcSources$spritePointerAddresses$1":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;->getSpriteIndex()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;->getSpriteIndex()I

    move-result v14

    const/16 v15, 0x10

    mul-int/2addr v14, v15

    int-to-long v14, v14

    const-wide/32 v30, 0x80029b4

    add-long v14, v14, v30

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-static {v13, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    .line 2100
    .end local v11    # "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;
    .end local v12    # "$i$a$-associate-MinishCapActorSpriteReader$resolveStaticNpcSources$spritePointerAddresses$1":I
    invoke-virtual {v11}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v11}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v11

    invoke-interface {v4, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_13

    .line 2102
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    :cond_1b
    nop

    .line 2098
    .end local v4    # "destination$iv$iv":Ljava/util/Map;
    .end local v7    # "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$associateTo":I
    nop

    .line 896
    .end local v1    # "$this$associate$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$associate":I
    .end local v3    # "capacity$iv":I
    move-object v1, v4

    .line 899
    .local v1, "spritePointerAddresses":Ljava/util/Map;
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 900
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 2103
    .local v3, "$i$f$map":I
    new-instance v4, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v2, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v4, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v2

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 2104
    .restart local v9    # "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_14
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1c

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 2105
    .local v11, "item$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    .local v12, "it":J
    const/4 v14, 0x0

    .line 900
    .local v14, "$i$a$-map-MinishCapActorSpriteReader$resolveStaticNpcSources$spriteReplies$1":I
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    move-object/from16 v30, v2

    const/16 v18, 0x10

    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .local v30, "$this$map$iv":Ljava/lang/Iterable;
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v15, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    .line 2105
    .end local v12    # "it":J
    .end local v14    # "$i$a$-map-MinishCapActorSpriteReader$resolveStaticNpcSources$spriteReplies$1":I
    invoke-interface {v4, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v30

    goto :goto_14

    .line 2106
    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    .end local v30    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v2    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_1c
    move-object/from16 v30, v2

    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    .restart local v30    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v8, v4

    check-cast v8, Ljava/util/List;

    .line 2103
    nop

    .line 899
    .end local v3    # "$i$f$map":I
    .end local v30    # "$this$map$iv":Ljava/lang/Iterable;
    const/4 v11, 0x2

    const/4 v12, 0x0

    const-wide/16 v9, 0x0

    invoke-static/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    .line 902
    .local v2, "spriteReplies":Ljava/util/Map;
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 903
    .local v3, "pointers":Ljava/util/HashMap;
    move-object v4, v1

    .local v4, "$this$forEach$iv":Ljava/util/Map;
    const/4 v7, 0x0

    .line 2107
    .local v7, "$i$f$forEach":I
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_15
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_22

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .local v9, "element$iv":Ljava/util/Map$Entry;
    const/4 v10, 0x0

    .line 903
    .local v10, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticNpcSources$3":I
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .local v11, "spriteIndex":I
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    .line 904
    .local v12, "address":J
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v2, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [B

    if-nez v14, :cond_1d

    move-object/from16 v18, v1

    move-object/from16 v30, v2

    goto/16 :goto_1a

    .line 905
    .local v14, "bytes":[B
    :cond_1d
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;

    move-object/from16 v18, v1

    const/4 v1, 0x0

    .end local v1    # "spritePointerAddresses":Ljava/util/Map;
    .local v18, "spritePointerAddresses":Ljava/util/Map;
    invoke-direct {v0, v14, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u32([BI)J

    move-result-wide v31

    const/4 v1, 0x4

    invoke-direct {v0, v14, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u32([BI)J

    move-result-wide v33

    const/16 v1, 0x8

    invoke-direct {v0, v14, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u32([BI)J

    move-result-wide v35

    move-object/from16 v30, v15

    invoke-direct/range {v30 .. v36}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;-><init>(JJJ)V

    .line 906
    .local v15, "value":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    sget-object v20, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual/range {v20 .. v20}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v30

    invoke-virtual/range {v20 .. v20}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v32

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;->getAnimations()J

    move-result-wide v34

    cmp-long v20, v30, v34

    if-gtz v20, :cond_1e

    cmp-long v20, v34, v32

    if-gtz v20, :cond_1e

    const/16 v20, 0x1

    goto :goto_16

    :cond_1e
    const/16 v20, 0x0

    :goto_16
    if-eqz v20, :cond_21

    sget-object v20, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual/range {v20 .. v20}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v30

    invoke-virtual/range {v20 .. v20}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v32

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;->getFrames()J

    move-result-wide v34

    cmp-long v20, v30, v34

    if-gtz v20, :cond_1f

    cmp-long v20, v34, v32

    if-gtz v20, :cond_1f

    const/16 v20, 0x1

    goto :goto_17

    :cond_1f
    const/16 v20, 0x0

    :goto_17
    if-eqz v20, :cond_21

    sget-object v20, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual/range {v20 .. v20}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v30

    invoke-virtual/range {v20 .. v20}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v32

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;->getGraphics()J

    move-result-wide v34

    cmp-long v20, v30, v34

    if-gtz v20, :cond_20

    cmp-long v20, v34, v32

    if-gtz v20, :cond_20

    const/16 v20, 0x1

    goto :goto_18

    :cond_20
    const/16 v20, 0x0

    :goto_18
    if-eqz v20, :cond_21

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 907
    move-object/from16 v30, v2

    .end local v2    # "spriteReplies":Ljava/util/Map;
    .local v30, "spriteReplies":Ljava/util/Map;
    move-object v2, v3

    check-cast v2, Ljava/util/Map;

    invoke-interface {v2, v1, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_19

    .line 906
    .end local v30    # "spriteReplies":Ljava/util/Map;
    .restart local v2    # "spriteReplies":Ljava/util/Map;
    :cond_21
    move-object/from16 v30, v2

    .line 909
    .end local v2    # "spriteReplies":Ljava/util/Map;
    .end local v14    # "bytes":[B
    .end local v15    # "value":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .restart local v30    # "spriteReplies":Ljava/util/Map;
    :goto_19
    nop

    .line 2107
    .end local v10    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticNpcSources$3":I
    .end local v11    # "spriteIndex":I
    .end local v12    # "address":J
    :goto_1a
    move-object/from16 v1, v18

    move-object/from16 v2, v30

    .end local v9    # "element$iv":Ljava/util/Map$Entry;
    goto/16 :goto_15

    .line 2108
    .end local v18    # "spritePointerAddresses":Ljava/util/Map;
    .end local v30    # "spriteReplies":Ljava/util/Map;
    .restart local v1    # "spritePointerAddresses":Ljava/util/Map;
    .restart local v2    # "spriteReplies":Ljava/util/Map;
    :cond_22
    move-object/from16 v18, v1

    move-object/from16 v30, v2

    .line 911
    .end local v1    # "spritePointerAddresses":Ljava/util/Map;
    .end local v2    # "spriteReplies":Ljava/util/Map;
    .end local v4    # "$this$forEach$iv":Ljava/util/Map;
    .end local v7    # "$i$f$forEach":I
    .restart local v18    # "spritePointerAddresses":Ljava/util/Map;
    .restart local v30    # "spriteReplies":Ljava/util/Map;
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 912
    .local v1, "animationPointerAddresses":Ljava/util/LinkedHashMap;
    move-object v2, v6

    check-cast v2, Ljava/util/Map;

    .local v2, "$this$forEach$iv":Ljava/util/Map;
    const/4 v4, 0x0

    .line 2109
    .local v4, "$i$f$forEach":I
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1b
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const-wide/16 v9, 0x4

    if-eqz v8, :cond_24

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .local v8, "element$iv":Ljava/util/Map$Entry;
    const/4 v11, 0x0

    .line 912
    .local v11, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticNpcSources$4":I
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v12, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;

    .line 913
    .local v13, "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;->getSpriteIndex()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;

    .line 914
    .local v14, "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    if-nez v14, :cond_23

    .line 915
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticNpcs:Ljava/util/Set;

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 916
    move-object/from16 v20, v2

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    goto :goto_1c

    .line 918
    :cond_23
    move-object v15, v1

    check-cast v15, Ljava/util/Map;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;->getAnimations()J

    move-result-wide v31

    move-object/from16 v20, v2

    .end local v2    # "$this$forEach$iv":Ljava/util/Map;
    .local v20, "$this$forEach$iv":Ljava/util/Map;
    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticAnimationIndex(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;)I

    move-result v2

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    .end local v8    # "element$iv":Ljava/util/Map$Entry;
    .local v34, "element$iv":Ljava/util/Map$Entry;
    int-to-long v7, v2

    mul-long/2addr v7, v9

    add-long v31, v31, v7

    invoke-static/range {v31 .. v32}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v15, v12, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 919
    .end local v14    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    nop

    .line 2109
    .end local v11    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticNpcSources$4":I
    .end local v12    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v13    # "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;
    :goto_1c
    move-object/from16 v2, v20

    move-object/from16 v7, v33

    .end local v34    # "element$iv":Ljava/util/Map$Entry;
    goto :goto_1b

    .line 2110
    .end local v20    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v2    # "$this$forEach$iv":Ljava/util/Map;
    :cond_24
    move-object/from16 v20, v2

    .line 920
    .end local v2    # "$this$forEach$iv":Ljava/util/Map;
    .end local v4    # "$i$f$forEach":I
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 921
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 2111
    .local v7, "$i$f$map":I
    new-instance v8, Ljava/util/ArrayList;

    const/16 v11, 0xa

    invoke-static {v4, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v8, v12}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v4

    .local v11, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 2112
    .local v12, "$i$f$mapTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1d
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_25

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 2113
    .local v14, "item$iv$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Ljava/lang/Long;

    .local v15, "it":Ljava/lang/Long;
    const/16 v20, 0x0

    .line 921
    .local v20, "$i$a$-map-MinishCapActorSpriteReader$resolveStaticNpcSources$animationPointerReplies$1":I
    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v16, 0x4

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v15, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    .line 2113
    .end local v15    # "it":Ljava/lang/Long;
    .end local v20    # "$i$a$-map-MinishCapActorSpriteReader$resolveStaticNpcSources$animationPointerReplies$1":I
    invoke-interface {v8, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const-wide/16 v9, 0x4

    goto :goto_1d

    .line 2114
    .end local v14    # "item$iv$iv":Ljava/lang/Object;
    :cond_25
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$mapTo":I
    move-object/from16 v36, v8

    check-cast v36, Ljava/util/List;

    .line 2111
    nop

    .line 920
    .end local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$map":I
    const/16 v39, 0x2

    const/16 v40, 0x0

    const-wide/16 v37, 0x0

    move-object/from16 v35, v2

    invoke-static/range {v35 .. v40}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    .line 923
    .local v2, "animationPointerReplies":Ljava/util/Map;
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 924
    .local v4, "animationAddresses":Ljava/util/LinkedHashMap;
    move-object v7, v1

    check-cast v7, Ljava/util/Map;

    .local v7, "$this$forEach$iv":Ljava/util/Map;
    const/4 v8, 0x0

    .line 2115
    .local v8, "$i$f$forEach":I
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1e
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_29

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    .local v10, "element$iv":Ljava/util/Map$Entry;
    const/4 v12, 0x0

    .line 924
    .local v12, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticNpcSources$5":I
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v13, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->longValue()J

    move-result-wide v14

    .line 925
    .local v14, "address":J
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v2, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    if-eqz v11, :cond_26

    move-object/from16 v33, v1

    const/4 v1, 0x0

    .end local v1    # "animationPointerAddresses":Ljava/util/LinkedHashMap;
    .local v33, "animationPointerAddresses":Ljava/util/LinkedHashMap;
    invoke-direct {v0, v11, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u32([BI)J

    move-result-wide v34

    invoke-static/range {v34 .. v35}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    goto :goto_1f

    .end local v33    # "animationPointerAddresses":Ljava/util/LinkedHashMap;
    .restart local v1    # "animationPointerAddresses":Ljava/util/LinkedHashMap;
    :cond_26
    move-object/from16 v33, v1

    .end local v1    # "animationPointerAddresses":Ljava/util/LinkedHashMap;
    .restart local v33    # "animationPointerAddresses":Ljava/util/LinkedHashMap;
    const/4 v11, 0x0

    :goto_1f
    move-object v1, v11

    .line 926
    .local v1, "animation":Ljava/lang/Long;
    if-eqz v1, :cond_27

    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    move-object/from16 v34, v7

    move/from16 v35, v8

    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .end local v8    # "$i$f$forEach":I
    .local v34, "$this$forEach$iv":Ljava/util/Map;
    .local v35, "$i$f$forEach":I
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-virtual {v11, v7, v8}, Lkotlin/ranges/LongRange;->contains(J)Z

    move-result v7

    if-eqz v7, :cond_28

    move-object v7, v4

    check-cast v7, Ljava/util/Map;

    invoke-interface {v7, v13, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_20

    .end local v34    # "$this$forEach$iv":Ljava/util/Map;
    .end local v35    # "$i$f$forEach":I
    .restart local v7    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v8    # "$i$f$forEach":I
    :cond_27
    move-object/from16 v34, v7

    move/from16 v35, v8

    .line 927
    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .end local v8    # "$i$f$forEach":I
    .restart local v34    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v35    # "$i$f$forEach":I
    :cond_28
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticNpcs:Ljava/util/Set;

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 928
    .end local v1    # "animation":Ljava/lang/Long;
    :goto_20
    nop

    .line 2115
    .end local v12    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticNpcSources$5":I
    .end local v13    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v14    # "address":J
    move-object/from16 v1, v33

    move-object/from16 v7, v34

    move/from16 v8, v35

    .end local v10    # "element$iv":Ljava/util/Map$Entry;
    goto :goto_1e

    .line 2116
    .end local v33    # "animationPointerAddresses":Ljava/util/LinkedHashMap;
    .end local v34    # "$this$forEach$iv":Ljava/util/Map;
    .end local v35    # "$i$f$forEach":I
    .local v1, "animationPointerAddresses":Ljava/util/LinkedHashMap;
    .restart local v7    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v8    # "$i$f$forEach":I
    :cond_29
    move-object/from16 v33, v1

    move-object/from16 v34, v7

    move/from16 v35, v8

    .line 929
    .end local v1    # "animationPointerAddresses":Ljava/util/LinkedHashMap;
    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .end local v8    # "$i$f$forEach":I
    .restart local v33    # "animationPointerAddresses":Ljava/util/LinkedHashMap;
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 930
    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v7

    invoke-static {v7, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/Iterable;

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 2117
    .local v8, "$i$f$map":I
    new-instance v9, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v7, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v9, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v9, Ljava/util/Collection;

    .local v9, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v7

    .local v10, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 2118
    .local v11, "$i$f$mapTo":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_21
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_2a

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 2119
    .local v13, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Ljava/lang/Long;

    .local v14, "it":Ljava/lang/Long;
    const/4 v15, 0x0

    .line 930
    .local v15, "$i$a$-map-MinishCapActorSpriteReader$resolveStaticNpcSources$animationReplies$1":I
    move-object/from16 v34, v2

    const/16 v16, 0x4

    .end local v2    # "animationPointerReplies":Ljava/util/Map;
    .local v34, "animationPointerReplies":Ljava/util/Map;
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v14, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    .line 2119
    .end local v14    # "it":Ljava/lang/Long;
    .end local v15    # "$i$a$-map-MinishCapActorSpriteReader$resolveStaticNpcSources$animationReplies$1":I
    invoke-interface {v9, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v34

    goto :goto_21

    .line 2120
    .end local v13    # "item$iv$iv":Ljava/lang/Object;
    .end local v34    # "animationPointerReplies":Ljava/util/Map;
    .restart local v2    # "animationPointerReplies":Ljava/util/Map;
    :cond_2a
    move-object/from16 v34, v2

    .end local v2    # "animationPointerReplies":Ljava/util/Map;
    .end local v9    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$mapTo":I
    .restart local v34    # "animationPointerReplies":Ljava/util/Map;
    move-object/from16 v37, v9

    check-cast v37, Ljava/util/List;

    .line 2117
    nop

    .line 929
    .end local v7    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$map":I
    const/16 v40, 0x2

    const/16 v41, 0x0

    const-wide/16 v38, 0x0

    move-object/from16 v36, v1

    invoke-static/range {v36 .. v41}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    .line 933
    .local v1, "animationReplies":Ljava/util/Map;
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 934
    .local v2, "frameAddresses":Ljava/util/LinkedHashMap;
    move-object v7, v4

    check-cast v7, Ljava/util/Map;

    .local v7, "$this$forEach$iv":Ljava/util/Map;
    const/4 v8, 0x0

    .line 2121
    .local v8, "$i$f$forEach":I
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_22
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_30

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    .local v10, "element$iv":Ljava/util/Map$Entry;
    const/4 v11, 0x0

    .line 934
    .local v11, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticNpcSources$6":I
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v12, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->longValue()J

    move-result-wide v13

    .line 935
    .local v13, "address":J
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-interface {v1, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [B

    if-eqz v15, :cond_2b

    invoke-static {v15}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v15

    if-eqz v15, :cond_2b

    invoke-virtual {v15}, Ljava/lang/Byte;->byteValue()B

    move-result v15

    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    goto :goto_23

    :cond_2b
    const/4 v15, 0x0

    .line 936
    .local v15, "frameIndex":Ljava/lang/Integer;
    :goto_23
    invoke-virtual {v6, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v35

    check-cast v35, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;

    .line 937
    .local v35, "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;
    if-eqz v35, :cond_2c

    move-object/from16 v36, v35

    .line 1694
    .local v36, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;
    const/16 v37, 0x0

    .line 937
    .local v37, "$i$a$-let-MinishCapActorSpriteReader$resolveStaticNpcSources$6$sprite$1":I
    invoke-virtual/range {v36 .. v36}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;->getSpriteIndex()I

    move-result v38

    move-object/from16 v39, v7

    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .local v39, "$this$forEach$iv":Ljava/util/Map;
    invoke-static/range {v38 .. v38}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;

    .end local v36    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;
    .end local v37    # "$i$a$-let-MinishCapActorSpriteReader$resolveStaticNpcSources$6$sprite$1":I
    goto :goto_24

    .end local v39    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v7    # "$this$forEach$iv":Ljava/util/Map;
    :cond_2c
    move-object/from16 v39, v7

    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v39    # "$this$forEach$iv":Ljava/util/Map;
    const/4 v7, 0x0

    .line 938
    .local v7, "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    :goto_24
    if-eqz v15, :cond_2f

    move/from16 v36, v8

    .end local v8    # "$i$f$forEach":I
    .local v36, "$i$f$forEach":I
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v8

    move-object/from16 v37, v9

    const/16 v9, 0xff

    if-ge v8, v9, :cond_2e

    if-nez v7, :cond_2d

    move-object/from16 v38, v10

    goto :goto_25

    .line 942
    :cond_2d
    move-object v8, v2

    check-cast v8, Ljava/util/Map;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;->getFrames()J

    move-result-wide v40

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v9

    const/16 v16, 0x4

    mul-int/lit8 v9, v9, 0x4

    move-object/from16 v38, v10

    .end local v10    # "element$iv":Ljava/util/Map$Entry;
    .local v38, "element$iv":Ljava/util/Map$Entry;
    int-to-long v9, v9

    add-long v40, v40, v9

    invoke-static/range {v40 .. v41}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v8, v12, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 943
    .end local v7    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .end local v15    # "frameIndex":Ljava/lang/Integer;
    .end local v35    # "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;
    goto :goto_26

    .line 938
    .end local v38    # "element$iv":Ljava/util/Map$Entry;
    .restart local v7    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .restart local v10    # "element$iv":Ljava/util/Map$Entry;
    .restart local v15    # "frameIndex":Ljava/lang/Integer;
    .restart local v35    # "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;
    :cond_2e
    move-object/from16 v38, v10

    .end local v10    # "element$iv":Ljava/util/Map$Entry;
    .restart local v38    # "element$iv":Ljava/util/Map$Entry;
    goto :goto_25

    .end local v36    # "$i$f$forEach":I
    .end local v38    # "element$iv":Ljava/util/Map$Entry;
    .restart local v8    # "$i$f$forEach":I
    .restart local v10    # "element$iv":Ljava/util/Map$Entry;
    :cond_2f
    move/from16 v36, v8

    move-object/from16 v37, v9

    move-object/from16 v38, v10

    .line 939
    .end local v8    # "$i$f$forEach":I
    .end local v10    # "element$iv":Ljava/util/Map$Entry;
    .restart local v36    # "$i$f$forEach":I
    .restart local v38    # "element$iv":Ljava/util/Map$Entry;
    :goto_25
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticNpcs:Ljava/util/Set;

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 940
    nop

    .line 2121
    .end local v7    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .end local v11    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticNpcSources$6":I
    .end local v12    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v13    # "address":J
    .end local v15    # "frameIndex":Ljava/lang/Integer;
    .end local v35    # "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;
    :goto_26
    move/from16 v8, v36

    move-object/from16 v9, v37

    move-object/from16 v7, v39

    .end local v38    # "element$iv":Ljava/util/Map$Entry;
    goto/16 :goto_22

    .line 2122
    .end local v36    # "$i$f$forEach":I
    .end local v39    # "$this$forEach$iv":Ljava/util/Map;
    .local v7, "$this$forEach$iv":Ljava/util/Map;
    .restart local v8    # "$i$f$forEach":I
    :cond_30
    move-object/from16 v39, v7

    move/from16 v36, v8

    .line 944
    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .end local v8    # "$i$f$forEach":I
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v8

    invoke-static {v8, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Ljava/lang/Iterable;

    invoke-static {v8}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 2123
    .local v8, "$i$f$map":I
    new-instance v9, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v5, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v9, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v9, Ljava/util/Collection;

    .restart local v9    # "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v5

    .local v10, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 2124
    .local v11, "$i$f$mapTo":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_27
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_31

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 2125
    .local v13, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Ljava/lang/Long;

    .restart local v14    # "it":Ljava/lang/Long;
    const/4 v15, 0x0

    .line 944
    .local v15, "$i$a$-map-MinishCapActorSpriteReader$resolveStaticNpcSources$frameReplies$1":I
    move-object/from16 v20, v5

    const/16 v16, 0x4

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .local v20, "$this$map$iv":Ljava/lang/Iterable;
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v14, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    .line 2125
    .end local v14    # "it":Ljava/lang/Long;
    .end local v15    # "$i$a$-map-MinishCapActorSpriteReader$resolveStaticNpcSources$frameReplies$1":I
    invoke-interface {v9, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v5, v20

    goto :goto_27

    .line 2126
    .end local v13    # "item$iv$iv":Ljava/lang/Object;
    .end local v20    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v5    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_31
    move-object/from16 v20, v5

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v9    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$mapTo":I
    .restart local v20    # "$this$map$iv":Ljava/lang/Iterable;
    move-object/from16 v41, v9

    check-cast v41, Ljava/util/List;

    .line 2123
    nop

    .line 944
    .end local v8    # "$i$f$map":I
    .end local v20    # "$this$map$iv":Ljava/lang/Iterable;
    const/16 v44, 0x2

    const/16 v45, 0x0

    const-wide/16 v42, 0x0

    move-object/from16 v40, v7

    invoke-static/range {v40 .. v45}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v5

    .line 946
    .local v5, "frameReplies":Ljava/util/Map;
    move-object v7, v6

    check-cast v7, Ljava/util/Map;

    .local v7, "$this$mapValues$iv":Ljava/util/Map;
    const/4 v8, 0x0

    .line 2127
    .local v8, "$i$f$mapValues":I
    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-interface {v7}, Ljava/util/Map;->size()I

    move-result v10

    invoke-static {v10}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v9, Ljava/util/Map;

    .local v9, "destination$iv$iv":Ljava/util/Map;
    move-object v10, v7

    .local v10, "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    const/4 v11, 0x0

    .line 2128
    .local v11, "$i$f$mapValuesTo":I
    invoke-interface {v10}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v12

    check-cast v12, Ljava/lang/Iterable;

    .local v12, "$this$associateByTo$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 2129
    .local v13, "$i$f$associateByTo":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_28
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_32

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 2130
    .local v15, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v20, v15

    check-cast v20, Ljava/util/Map$Entry;

    .local v20, "it$iv$iv":Ljava/util/Map$Entry;
    const/16 v35, 0x0

    .line 2128
    .local v35, "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1$iv$iv":I
    move-object/from16 v36, v7

    .end local v7    # "$this$mapValues$iv":Ljava/util/Map;
    .local v36, "$this$mapValues$iv":Ljava/util/Map;
    invoke-interface/range {v20 .. v20}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    .line 2130
    .end local v20    # "it$iv$iv":Ljava/util/Map$Entry;
    .end local v35    # "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1$iv$iv":I
    move-object/from16 v20, v15

    check-cast v20, Ljava/util/Map$Entry;

    const/16 v35, 0x0

    .line 946
    .local v35, "$i$a$-mapValues-MinishCapActorSpriteReader$resolveStaticNpcSources$paletteTableAddresses$1":I
    invoke-interface/range {v20 .. v20}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;

    .line 947
    .local v20, "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;
    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;->getPaletteId()I

    move-result v37

    move/from16 v38, v8

    const/16 v22, 0x16

    .end local v8    # "$i$f$mapValues":I
    .local v38, "$i$f$mapValues":I
    add-int/lit8 v8, v37, -0x16

    move-object/from16 v37, v10

    move/from16 v39, v11

    .end local v10    # "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    .end local v11    # "$i$f$mapValuesTo":I
    .local v37, "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    .local v39, "$i$f$mapValuesTo":I
    int-to-long v10, v8

    const-wide/16 v31, 0x4

    mul-long v10, v10, v31

    const-wide/32 v40, 0x8133368

    add-long v10, v10, v40

    .end local v20    # "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;
    .end local v35    # "$i$a$-mapValues-MinishCapActorSpriteReader$resolveStaticNpcSources$paletteTableAddresses$1":I
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    .line 2130
    invoke-interface {v9, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v7, v36

    move-object/from16 v10, v37

    move/from16 v8, v38

    move/from16 v11, v39

    goto :goto_28

    .line 2132
    .end local v15    # "element$iv$iv$iv":Ljava/lang/Object;
    .end local v36    # "$this$mapValues$iv":Ljava/util/Map;
    .end local v37    # "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    .end local v38    # "$i$f$mapValues":I
    .end local v39    # "$i$f$mapValuesTo":I
    .restart local v7    # "$this$mapValues$iv":Ljava/util/Map;
    .restart local v8    # "$i$f$mapValues":I
    .restart local v10    # "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    .restart local v11    # "$i$f$mapValuesTo":I
    :cond_32
    move-object/from16 v36, v7

    move/from16 v38, v8

    move-object/from16 v37, v10

    move/from16 v39, v11

    .line 2128
    .end local v7    # "$this$mapValues$iv":Ljava/util/Map;
    .end local v8    # "$i$f$mapValues":I
    .end local v10    # "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    .end local v11    # "$i$f$mapValuesTo":I
    .end local v12    # "$this$associateByTo$iv$iv$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$associateByTo":I
    .restart local v36    # "$this$mapValues$iv":Ljava/util/Map;
    .restart local v37    # "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    .restart local v38    # "$i$f$mapValues":I
    .restart local v39    # "$i$f$mapValuesTo":I
    nop

    .line 2127
    .end local v9    # "destination$iv$iv":Ljava/util/Map;
    .end local v37    # "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    .end local v39    # "$i$f$mapValuesTo":I
    nop

    .line 946
    .end local v36    # "$this$mapValues$iv":Ljava/util/Map;
    .end local v38    # "$i$f$mapValues":I
    move-object v7, v9

    .line 949
    .local v7, "paletteTableAddresses":Ljava/util/Map;
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 950
    invoke-interface {v7}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 2133
    .local v10, "$i$f$map":I
    new-instance v11, Ljava/util/ArrayList;

    const/16 v12, 0xa

    invoke-static {v9, v12}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v11, v12}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v11, Ljava/util/Collection;

    .local v11, "destination$iv$iv":Ljava/util/Collection;
    move-object v12, v9

    .local v12, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 2134
    .local v13, "$i$f$mapTo":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_29
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_33

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 2135
    .local v15, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v20, v15

    check-cast v20, Ljava/lang/Number;

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Number;->longValue()J

    move-result-wide v31

    .local v31, "it":J
    const/16 v20, 0x0

    .line 950
    .local v20, "$i$a$-map-MinishCapActorSpriteReader$resolveStaticNpcSources$paletteTableReplies$1":I
    move-object/from16 v22, v9

    .end local v9    # "$this$map$iv":Ljava/lang/Iterable;
    .local v22, "$this$map$iv":Ljava/lang/Iterable;
    invoke-static/range {v31 .. v32}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    move/from16 v25, v10

    const/16 v16, 0x4

    .end local v10    # "$i$f$map":I
    .local v25, "$i$f$map":I
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    .line 2135
    .end local v20    # "$i$a$-map-MinishCapActorSpriteReader$resolveStaticNpcSources$paletteTableReplies$1":I
    .end local v31    # "it":J
    invoke-interface {v11, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v9, v22

    move/from16 v10, v25

    goto :goto_29

    .line 2136
    .end local v15    # "item$iv$iv":Ljava/lang/Object;
    .end local v22    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v25    # "$i$f$map":I
    .restart local v9    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v10    # "$i$f$map":I
    :cond_33
    move-object/from16 v22, v9

    move/from16 v25, v10

    .end local v9    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$map":I
    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$mapTo":I
    .restart local v22    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v25    # "$i$f$map":I
    move-object v9, v11

    check-cast v9, Ljava/util/List;

    .line 2133
    nop

    .line 949
    .end local v22    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v25    # "$i$f$map":I
    const/4 v12, 0x2

    const/4 v13, 0x0

    const-wide/16 v10, 0x0

    invoke-static/range {v8 .. v13}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v8

    .line 952
    .local v8, "paletteTableReplies":Ljava/util/Map;
    move-object v9, v2

    check-cast v9, Ljava/util/Map;

    .local v9, "$this$forEach$iv":Ljava/util/Map;
    const/4 v10, 0x0

    .line 2137
    .local v10, "$i$f$forEach":I
    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2a
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_42

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    .local v12, "element$iv":Ljava/util/Map$Entry;
    const/4 v13, 0x0

    .line 952
    .local v13, "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticNpcSources$7":I
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .local v14, "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->longValue()J

    move-result-wide v15

    .line 953
    .local v15, "frameAddress":J
    invoke-virtual {v6, v14}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;

    if-nez v20, :cond_34

    move-object/from16 v35, v1

    move-object/from16 v25, v2

    move-object/from16 v22, v3

    move-object/from16 v26, v4

    move-object/from16 v31, v5

    move-object/from16 v32, v6

    move-object/from16 v19, v7

    goto/16 :goto_32

    .line 954
    .local v20, "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;
    :cond_34
    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;->getSpriteIndex()I

    move-result v22

    move-object/from16 v25, v2

    .end local v2    # "frameAddresses":Ljava/util/LinkedHashMap;
    .local v25, "frameAddresses":Ljava/util/LinkedHashMap;
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;

    if-nez v2, :cond_35

    move-object/from16 v35, v1

    move-object/from16 v22, v3

    move-object/from16 v26, v4

    move-object/from16 v31, v5

    move-object/from16 v32, v6

    move-object/from16 v19, v7

    goto/16 :goto_32

    .line 955
    .local v2, "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    :cond_35
    move-object/from16 v22, v3

    .end local v3    # "pointers":Ljava/util/HashMap;
    .local v22, "pointers":Ljava/util/HashMap;
    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 956
    .local v3, "frame":[B
    move-object/from16 v31, v5

    .end local v5    # "frameReplies":Ljava/util/Map;
    .local v31, "frameReplies":Ljava/util/Map;
    invoke-static {v7, v14}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v8, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    .line 957
    .local v5, "paletteEntry":[B
    if-eqz v3, :cond_41

    if-nez v5, :cond_36

    move-object/from16 v35, v1

    move-object/from16 v36, v2

    move-object/from16 v52, v3

    move-object/from16 v26, v4

    move-object/from16 v54, v5

    move-object/from16 v32, v6

    move-object/from16 v19, v7

    goto/16 :goto_31

    .line 961
    :cond_36
    move-object/from16 v32, v6

    .end local v6    # "definitions":Ljava/util/LinkedHashMap;
    .local v32, "definitions":Ljava/util/LinkedHashMap;
    move-object v6, v4

    check-cast v6, Ljava/util/Map;

    invoke-static {v6, v14}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v6, [B

    move-object/from16 v35, v1

    const/4 v1, 0x0

    .end local v1    # "animationReplies":Ljava/util/Map;
    .local v35, "animationReplies":Ljava/util/Map;
    aget-byte v6, v6, v1

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v6

    .line 962
    .local v6, "frameIndex":I
    move-object/from16 v26, v4

    .end local v4    # "animationAddresses":Ljava/util/LinkedHashMap;
    .local v26, "animationAddresses":Ljava/util/LinkedHashMap;
    aget-byte v4, v3, v1

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v4

    .line 963
    .local v4, "tileCount":I
    move-object/from16 v19, v7

    const/4 v1, 0x2

    .end local v7    # "paletteTableAddresses":Ljava/util/Map;
    .local v19, "paletteTableAddresses":Ljava/util/Map;
    invoke-direct {v0, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v7

    .line 964
    .local v7, "firstTile":I
    const/4 v1, 0x0

    invoke-direct {v0, v5, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u32([BI)J

    move-result-wide v38

    const-wide/32 v40, 0xffffff

    and-long v38, v38, v40

    .line 965
    .local v38, "paletteOffset":J
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;->getGraphics()J

    move-result-wide v40

    move-object/from16 v36, v2

    .end local v2    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .local v36, "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    int-to-long v1, v7

    const-wide/16 v43, 0x20

    mul-long v1, v1, v43

    add-long v40, v40, v1

    .line 966
    .local v40, "graphicsAddress":J
    mul-int/lit8 v1, v4, 0x20

    .line 967
    .local v1, "graphicsSize":I
    const-wide/32 v43, 0x85a2e80

    add-long v50, v38, v43

    .line 968
    .local v50, "paletteAddress":J
    const/4 v2, 0x1

    if-gt v2, v4, :cond_37

    const/16 v2, 0x81

    if-ge v4, v2, :cond_37

    const/4 v2, 0x1

    goto :goto_2b

    :cond_37
    const/4 v2, 0x0

    :goto_2b
    if-eqz v2, :cond_40

    .line 969
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v2}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v43

    invoke-virtual {v2}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v45

    cmp-long v2, v40, v45

    if-gtz v2, :cond_38

    cmp-long v2, v43, v40

    if-gtz v2, :cond_38

    const/4 v2, 0x1

    goto :goto_2c

    :cond_38
    const/4 v2, 0x0

    :goto_2c
    if-eqz v2, :cond_3f

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v2}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v43

    invoke-virtual {v2}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v45

    move-object/from16 v52, v3

    .end local v3    # "frame":[B
    .local v52, "frame":[B
    int-to-long v2, v1

    add-long v2, v40, v2

    const-wide/16 v47, 0x1

    sub-long v2, v2, v47

    cmp-long v43, v43, v2

    if-gtz v43, :cond_39

    cmp-long v2, v2, v45

    if-gtz v2, :cond_39

    const/4 v2, 0x1

    goto :goto_2d

    :cond_39
    const/4 v2, 0x0

    :goto_2d
    if-eqz v2, :cond_3e

    .line 970
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v2}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v43

    invoke-virtual {v2}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v2

    cmp-long v2, v50, v2

    if-gtz v2, :cond_3a

    cmp-long v2, v43, v50

    if-gtz v2, :cond_3a

    const/4 v2, 0x1

    goto :goto_2e

    :cond_3a
    const/4 v2, 0x0

    :goto_2e
    if-eqz v2, :cond_3d

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM:Lkotlin/ranges/LongRange;

    invoke-virtual {v2}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v43

    invoke-virtual {v2}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v2

    move/from16 v53, v4

    .end local v4    # "tileCount":I
    .local v53, "tileCount":I
    const/16 v4, 0x1f

    move-object/from16 v54, v5

    .end local v5    # "paletteEntry":[B
    .local v54, "paletteEntry":[B
    int-to-long v4, v4

    add-long v4, v50, v4

    cmp-long v43, v43, v4

    if-gtz v43, :cond_3b

    cmp-long v2, v4, v2

    if-gtz v2, :cond_3b

    const/4 v2, 0x1

    goto :goto_2f

    :cond_3b
    const/4 v2, 0x0

    :goto_2f
    if-nez v2, :cond_3c

    goto :goto_30

    .line 974
    :cond_3c
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->staticNpcSources:Ljava/util/Map;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;

    .line 975
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;->getSpriteIndex()I

    move-result v5

    invoke-direct {v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;-><init>(II)V

    .line 976
    nop

    .line 977
    nop

    .line 978
    nop

    .line 974
    move-object/from16 v43, v3

    move-object/from16 v44, v4

    move-wide/from16 v45, v40

    move/from16 v47, v1

    move-wide/from16 v48, v50

    invoke-direct/range {v43 .. v49}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;JIJ)V

    invoke-interface {v2, v14, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 980
    .end local v1    # "graphicsSize":I
    .end local v6    # "frameIndex":I
    .end local v7    # "firstTile":I
    .end local v20    # "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;
    .end local v36    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .end local v38    # "paletteOffset":J
    .end local v40    # "graphicsAddress":J
    .end local v50    # "paletteAddress":J
    .end local v52    # "frame":[B
    .end local v53    # "tileCount":I
    .end local v54    # "paletteEntry":[B
    goto :goto_32

    .line 970
    .restart local v1    # "graphicsSize":I
    .restart local v4    # "tileCount":I
    .restart local v5    # "paletteEntry":[B
    .restart local v6    # "frameIndex":I
    .restart local v7    # "firstTile":I
    .restart local v20    # "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;
    .restart local v36    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .restart local v38    # "paletteOffset":J
    .restart local v40    # "graphicsAddress":J
    .restart local v50    # "paletteAddress":J
    .restart local v52    # "frame":[B
    :cond_3d
    move/from16 v53, v4

    move-object/from16 v54, v5

    .end local v4    # "tileCount":I
    .end local v5    # "paletteEntry":[B
    .restart local v53    # "tileCount":I
    .restart local v54    # "paletteEntry":[B
    goto :goto_30

    .line 969
    .end local v53    # "tileCount":I
    .end local v54    # "paletteEntry":[B
    .restart local v4    # "tileCount":I
    .restart local v5    # "paletteEntry":[B
    :cond_3e
    move/from16 v53, v4

    move-object/from16 v54, v5

    .end local v4    # "tileCount":I
    .end local v5    # "paletteEntry":[B
    .restart local v53    # "tileCount":I
    .restart local v54    # "paletteEntry":[B
    goto :goto_30

    .end local v52    # "frame":[B
    .end local v53    # "tileCount":I
    .end local v54    # "paletteEntry":[B
    .restart local v3    # "frame":[B
    .restart local v4    # "tileCount":I
    .restart local v5    # "paletteEntry":[B
    :cond_3f
    move-object/from16 v52, v3

    move/from16 v53, v4

    move-object/from16 v54, v5

    .end local v3    # "frame":[B
    .end local v4    # "tileCount":I
    .end local v5    # "paletteEntry":[B
    .restart local v52    # "frame":[B
    .restart local v53    # "tileCount":I
    .restart local v54    # "paletteEntry":[B
    goto :goto_30

    .line 968
    .end local v52    # "frame":[B
    .end local v53    # "tileCount":I
    .end local v54    # "paletteEntry":[B
    .restart local v3    # "frame":[B
    .restart local v4    # "tileCount":I
    .restart local v5    # "paletteEntry":[B
    :cond_40
    move-object/from16 v52, v3

    move/from16 v53, v4

    move-object/from16 v54, v5

    .line 971
    .end local v3    # "frame":[B
    .end local v4    # "tileCount":I
    .end local v5    # "paletteEntry":[B
    .restart local v52    # "frame":[B
    .restart local v53    # "tileCount":I
    .restart local v54    # "paletteEntry":[B
    :goto_30
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticNpcs:Ljava/util/Set;

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 972
    goto :goto_32

    .line 957
    .end local v19    # "paletteTableAddresses":Ljava/util/Map;
    .end local v26    # "animationAddresses":Ljava/util/LinkedHashMap;
    .end local v32    # "definitions":Ljava/util/LinkedHashMap;
    .end local v35    # "animationReplies":Ljava/util/Map;
    .end local v36    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .end local v38    # "paletteOffset":J
    .end local v40    # "graphicsAddress":J
    .end local v50    # "paletteAddress":J
    .end local v52    # "frame":[B
    .end local v53    # "tileCount":I
    .end local v54    # "paletteEntry":[B
    .local v1, "animationReplies":Ljava/util/Map;
    .restart local v2    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .restart local v3    # "frame":[B
    .local v4, "animationAddresses":Ljava/util/LinkedHashMap;
    .restart local v5    # "paletteEntry":[B
    .local v6, "definitions":Ljava/util/LinkedHashMap;
    .local v7, "paletteTableAddresses":Ljava/util/Map;
    :cond_41
    move-object/from16 v35, v1

    move-object/from16 v36, v2

    move-object/from16 v52, v3

    move-object/from16 v26, v4

    move-object/from16 v54, v5

    move-object/from16 v32, v6

    move-object/from16 v19, v7

    .line 958
    .end local v1    # "animationReplies":Ljava/util/Map;
    .end local v2    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .end local v3    # "frame":[B
    .end local v4    # "animationAddresses":Ljava/util/LinkedHashMap;
    .end local v5    # "paletteEntry":[B
    .end local v6    # "definitions":Ljava/util/LinkedHashMap;
    .end local v7    # "paletteTableAddresses":Ljava/util/Map;
    .restart local v19    # "paletteTableAddresses":Ljava/util/Map;
    .restart local v26    # "animationAddresses":Ljava/util/LinkedHashMap;
    .restart local v32    # "definitions":Ljava/util/LinkedHashMap;
    .restart local v35    # "animationReplies":Ljava/util/Map;
    .restart local v36    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .restart local v52    # "frame":[B
    .restart local v54    # "paletteEntry":[B
    :goto_31
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->unsupportedStaticNpcs:Ljava/util/Set;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 959
    nop

    .line 2137
    .end local v13    # "$i$a$-forEach-MinishCapActorSpriteReader$resolveStaticNpcSources$7":I
    .end local v14    # "key":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .end local v15    # "frameAddress":J
    .end local v20    # "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$NpcDefinition;
    .end local v36    # "sprite":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SpritePointers;
    .end local v52    # "frame":[B
    .end local v54    # "paletteEntry":[B
    :goto_32
    move-object/from16 v7, v19

    move-object/from16 v3, v22

    move-object/from16 v2, v25

    move-object/from16 v4, v26

    move-object/from16 v5, v31

    move-object/from16 v6, v32

    move-object/from16 v1, v35

    .end local v12    # "element$iv":Ljava/util/Map$Entry;
    goto/16 :goto_2a

    .line 2138
    .end local v19    # "paletteTableAddresses":Ljava/util/Map;
    .end local v22    # "pointers":Ljava/util/HashMap;
    .end local v25    # "frameAddresses":Ljava/util/LinkedHashMap;
    .end local v26    # "animationAddresses":Ljava/util/LinkedHashMap;
    .end local v31    # "frameReplies":Ljava/util/Map;
    .end local v32    # "definitions":Ljava/util/LinkedHashMap;
    .end local v35    # "animationReplies":Ljava/util/Map;
    .restart local v1    # "animationReplies":Ljava/util/Map;
    .local v2, "frameAddresses":Ljava/util/LinkedHashMap;
    .local v3, "pointers":Ljava/util/HashMap;
    .restart local v4    # "animationAddresses":Ljava/util/LinkedHashMap;
    .local v5, "frameReplies":Ljava/util/Map;
    .restart local v6    # "definitions":Ljava/util/LinkedHashMap;
    .restart local v7    # "paletteTableAddresses":Ljava/util/Map;
    :cond_42
    nop

    .line 981
    .end local v9    # "$this$forEach$iv":Ljava/util/Map;
    .end local v10    # "$i$f$forEach":I
    return-void
.end method

.method private final staticAnimationIndex(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;)I
    .locals 1
    .param p1, "key"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .line 1012
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 1015
    const/4 v0, 0x0

    goto :goto_0

    .line 1014
    :pswitch_0
    const/4 v0, 0x2

    goto :goto_0

    .line 1013
    :pswitch_1
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getType2()I

    move-result v0

    and-int/lit8 v0, v0, 0x3

    .line 1016
    :goto_0
    return v0

    :pswitch_data_0
    .packed-switch 0x31
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final staticCompositeFrames(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;[B)Ljava/util/List;
    .locals 6
    .param p1, "key"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .param p2, "frame"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;",
            "[B)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 807
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getId()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x0

    sparse-switch v0, :sswitch_data_0

    .line 827
    const/4 v0, 0x0

    goto/16 :goto_0

    .line 816
    :sswitch_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v0

    move-object v1, v0

    .local v1, "$this$staticCompositeFrames_u24lambda_u24108":Ljava/util/List;
    const/4 v5, 0x0

    .line 817
    .local v5, "$i$a$-buildList-MinishCapActorSpriteReader$staticCompositeFrames$1":I
    aget-byte v2, p2, v2

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v2

    and-int/lit8 v2, v2, 0x7f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 818
    aget-byte v2, p2, v4

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 819
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getType()I

    move-result v2

    if-ge v2, v3, :cond_0

    aget-byte v2, p2, v3

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v2

    and-int/lit8 v2, v2, 0x3f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 820
    :cond_0
    nop

    .line 816
    .end local v1    # "$this$staticCompositeFrames_u24lambda_u24108":Ljava/util/List;
    .end local v5    # "$i$a$-buildList-MinishCapActorSpriteReader$staticCompositeFrames$1":I
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    goto/16 :goto_0

    .line 815
    :sswitch_1
    new-array v0, v3, [Ljava/lang/Integer;

    aget-byte v2, p2, v2

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v2

    and-int/lit8 v2, v2, 0x7f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v4

    aget-byte v2, p2, v4

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 821
    :sswitch_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v0

    move-object v1, v0

    .local v1, "$this$staticCompositeFrames_u24lambda_u24109":Ljava/util/List;
    const/4 v5, 0x0

    .line 822
    .local v5, "$i$a$-buildList-MinishCapActorSpriteReader$staticCompositeFrames$2":I
    aget-byte v2, p2, v2

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v2

    and-int/lit8 v2, v2, 0x3f

    add-int/lit8 v2, v2, 0x46

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 823
    aget-byte v2, p2, v4

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v2

    and-int/lit8 v2, v2, 0x3f

    add-int/lit8 v2, v2, 0x2d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 824
    aget-byte v2, p2, v3

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v2

    and-int/lit8 v2, v2, 0x3f

    .line 825
    .local v2, "accessory":I
    if-eqz v2, :cond_1

    add-int/lit8 v3, v2, 0x4b

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 826
    :cond_1
    nop

    .line 821
    .end local v1    # "$this$staticCompositeFrames_u24lambda_u24109":Ljava/util/List;
    .end local v2    # "accessory":I
    .end local v5    # "$i$a$-buildList-MinishCapActorSpriteReader$staticCompositeFrames$2":I
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 809
    :sswitch_3
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getDelayedTimer()I

    move-result v0

    ushr-int/2addr v0, v1

    and-int/2addr v0, v2

    .line 811
    .local v0, "direction":I
    new-array v2, v3, [Ljava/lang/Integer;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->TOWNSPERSON_HEAD_FRAMES:[I

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getType()I

    move-result v5

    aget v3, v3, v5

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->TOWNSPERSON_DIRECTION_FRAME_OFFSETS:[I

    aget v5, v5, v0

    add-int/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    .line 812
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->TOWNSPERSON_BODY_FRAMES:[I

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getType()I

    move-result v5

    aget v3, v3, v5

    aget-byte v4, p2, v4

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v4

    add-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    .line 811
    nop

    .line 810
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 828
    .end local v0    # "direction":I
    :goto_0
    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x6 -> :sswitch_3
        0x8 -> :sswitch_2
        0x29 -> :sswitch_1
        0x2a -> :sswitch_0
    .end sparse-switch
.end method

.method private final staticCompositeOffsets(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;I[B)Ljava/util/List;
    .locals 8
    .param p1, "key"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;
    .param p2, "partCount"    # I
    .param p3, "bytes"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;",
            "I[B)",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 835
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v0

    move-object v1, v0

    .local v1, "$this$staticCompositeOffsets_u24lambda_u24110":Ljava/util/List;
    const/4 v2, 0x0

    .line 836
    .local v2, "$i$a$-buildList-MinishCapActorSpriteReader$staticCompositeOffsets$offsets$1":I
    const/4 v3, 0x0

    .line 837
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 836
    aget-byte v5, p3, v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x1

    aget-byte v7, p3, v6

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 837
    invoke-static {v4, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 838
    const/4 v4, 0x3

    if-ne p2, v4, :cond_0

    const/4 v5, 0x2

    aget-byte v5, p3, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aget-byte v4, p3, v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 839
    :cond_0
    nop

    .line 835
    .end local v1    # "$this$staticCompositeOffsets_u24lambda_u24110":Ljava/util/List;
    .end local v2    # "$i$a$-buildList-MinishCapActorSpriteReader$staticCompositeOffsets$offsets$1":I
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 840
    .local v0, "offsets":Ljava/util/List;
    move-object v1, v0

    .line 1694
    .local v1, "it":Ljava/util/List;
    const/4 v2, 0x0

    .line 840
    .local v2, "$i$a$-takeIf-MinishCapActorSpriteReader$staticCompositeOffsets$1":I
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ROM_STATIC_COMPOSITE_NPCS:Ljava/util/Set;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ne v4, p2, :cond_1

    move v3, v6

    .end local v1    # "it":Ljava/util/List;
    .end local v2    # "$i$a$-takeIf-MinishCapActorSpriteReader$staticCompositeOffsets$1":I
    :cond_1
    if-eqz v3, :cond_2

    move-object v1, v0

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method private final staticCompositeRecipe(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;
    .locals 33
    .param p1, "key"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;

    .line 754
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getId()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/16 v3, 0x51

    .line 771
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 754
    const/4 v4, 0x4

    .line 796
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 754
    const/4 v6, 0x0

    const/4 v7, 0x2

    .line 800
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 754
    const/4 v9, 0x1

    .line 799
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 754
    sparse-switch v0, :sswitch_data_0

    .line 803
    goto/16 :goto_3

    .line 773
    :sswitch_0
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getType()I

    move-result v0

    if-ltz v0, :cond_0

    if-ge v0, v4, :cond_0

    move v0, v9

    goto :goto_0

    :cond_0
    move v0, v6

    :goto_0
    if-eqz v0, :cond_3

    .line 774
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;

    .line 775
    nop

    .line 776
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getType()I

    move-result v0

    int-to-long v4, v0

    const-wide/16 v11, 0x10

    mul-long/2addr v4, v11

    const-wide/32 v11, 0x8110ca8

    add-long v13, v4, v11

    .line 777
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getType()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    add-int/lit8 v15, v0, 0x2

    .line 778
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getType()I

    move-result v0

    if-ge v0, v7, :cond_1

    .line 779
    new-array v0, v2, [Ljava/lang/Integer;

    aput-object v3, v0, v6

    aput-object v3, v0, v9

    aput-object v10, v0, v7

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v16, v0

    goto :goto_1

    .line 781
    :cond_1
    new-array v0, v7, [Ljava/lang/Integer;

    aput-object v3, v0, v6

    aput-object v3, v0, v9

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v16, v0

    .line 774
    :goto_1
    nop

    .line 783
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getType()I

    move-result v0

    if-ge v0, v7, :cond_2

    .line 784
    invoke-static {v8, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    move-object/from16 v19, v0

    goto :goto_2

    .line 786
    :cond_2
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    move-object/from16 v19, v0

    .line 774
    :goto_2
    const/16 v20, 0x30

    const/16 v21, 0x0

    const/16 v12, 0x3f

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object v11, v1

    invoke-direct/range {v11 .. v21}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;-><init>(IJILjava/util/List;Ljava/util/List;Ljava/lang/Long;Ljava/util/Map;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto/16 :goto_3

    .line 790
    :cond_3
    goto/16 :goto_3

    .line 767
    :sswitch_1
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;

    .line 768
    nop

    .line 769
    nop

    .line 770
    nop

    .line 771
    new-array v0, v7, [Ljava/lang/Integer;

    aput-object v3, v0, v6

    aput-object v3, v0, v9

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v27

    .line 767
    const/16 v31, 0x70

    const/16 v32, 0x0

    const/16 v23, 0x3e

    const-wide/32 v24, 0x8110c00

    const/16 v26, 0x2

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-object/from16 v22, v1

    invoke-direct/range {v22 .. v32}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;-><init>(IJILjava/util/List;Ljava/util/List;Ljava/lang/Long;Ljava/util/Map;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto/16 :goto_3

    .line 792
    :sswitch_2
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;

    .line 793
    nop

    .line 794
    nop

    .line 795
    nop

    .line 796
    new-array v0, v2, [Ljava/lang/Integer;

    aput-object v5, v0, v6

    aput-object v5, v0, v9

    aput-object v5, v0, v7

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 792
    nop

    .line 798
    new-array v2, v2, [Lkotlin/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v6

    .line 799
    invoke-static {v10, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v9

    .line 798
    nop

    .line 800
    invoke-static {v8, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v7

    .line 798
    nop

    .line 797
    invoke-static {v2}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v10

    .line 792
    const/16 v11, 0x30

    const/4 v12, 0x0

    const/16 v3, 0x2b

    const-wide/32 v4, 0x810f534

    const/4 v6, 0x6

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v2, v1

    move-object v7, v0

    invoke-direct/range {v2 .. v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;-><init>(IJILjava/util/List;Ljava/util/List;Ljava/lang/Long;Ljava/util/Map;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_3

    .line 755
    :sswitch_3
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->TOWNSPERSON_DELAYED_TYPES:Ljava/util/Set;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getType()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 756
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;

    .line 757
    nop

    .line 758
    nop

    .line 759
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getDelayedTimer()I

    move-result v0

    and-int/lit8 v0, v0, 0x6

    ushr-int/2addr v0, v9

    add-int/lit8 v14, v0, 0x4

    .line 760
    new-array v0, v7, [Ljava/lang/Integer;

    const/16 v2, 0x3e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v9

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v15

    .line 761
    new-array v0, v7, [Ljava/lang/Integer;

    const/16 v2, 0x3a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v6

    const/16 v2, 0x39

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v9

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v16

    .line 762
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$DormantNpcKey;->getType()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    int-to-long v2, v0

    const-wide/32 v4, 0x81146f4

    add-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v17

    .line 756
    const/16 v19, 0x40

    const/16 v20, 0x0

    const/16 v11, 0x39

    const-wide/32 v12, 0x810b6d4

    const/16 v18, 0x0

    move-object v10, v1

    invoke-direct/range {v10 .. v20}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRecipe;-><init>(IJILjava/util/List;Ljava/util/List;Ljava/lang/Long;Ljava/util/Map;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_3

    .line 765
    :cond_4
    nop

    .line 804
    :goto_3
    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x6 -> :sswitch_3
        0x8 -> :sswitch_2
        0x29 -> :sswitch_1
        0x2a -> :sswitch_0
    .end sparse-switch
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "$this$u16"    # [B
    .param p2, "offset"    # I

    .line 1564
    aget-byte v0, p1, p2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v0

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final u32([BI)J
    .locals 5
    .param p1, "$this$u32"    # [B
    .param p2, "offset"    # I

    .line 1565
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v0

    int-to-long v0, v0

    add-int/lit8 v2, p2, 0x2

    invoke-direct {p0, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0
.end method

.method private final u8(B)I
    .locals 1
    .param p1, "$this$u8"    # B

    .line 1563
    and-int/lit16 v0, p1, 0xff

    return v0
.end method

.method private final validFrame(II)Z
    .locals 3
    .param p1, "spriteIndex"    # I
    .param p2, "frameIndex"    # I

    .line 1553
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p1, :cond_0

    const/16 v2, 0x400

    if-ge p1, v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-eqz v2, :cond_2

    if-ltz p2, :cond_1

    const/16 v2, 0xff

    if-ge p2, v2, :cond_1

    move v2, v0

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    move v0, v1

    :goto_2
    return v0
.end method

.method private final visualKey(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ActorVisualKey;
    .locals 18
    .param p1, "$this$visualKey"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .line 1535
    new-instance v17, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ActorVisualKey;

    move-object/from16 v0, v17

    .line 1536
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v1

    .line 1537
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteIndex()I

    move-result v3

    .line 1538
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFrameIndex()I

    move-result v4

    .line 1539
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getExtraSpriteIndex()I

    move-result v5

    .line 1540
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getVramTile()I

    move-result v6

    .line 1541
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getPaletteBank()I

    move-result v7

    .line 1542
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFlipX()Z

    move-result v8

    .line 1543
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFlipY()Z

    move-result v9

    .line 1544
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteOffsetX()I

    move-result v10

    .line 1545
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteOffsetY()I

    move-result v11

    .line 1546
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getZ()I

    move-result v12

    .line 1547
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getEightBpp()Z

    move-result v13

    .line 1548
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteOrientation()I

    move-result v14

    .line 1549
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getCustomFrameList()J

    move-result-wide v15

    .line 1535
    invoke-direct/range {v0 .. v16}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$ActorVisualKey;-><init>(JIIIIIZZIIIZIJ)V

    .line 1550
    return-object v17
.end method


# virtual methods
.method public final readFrame(Ljava/util/List;IIIILjava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;
    .locals 47
    .param p1, "actors"    # Ljava/util/List;
    .param p2, "scrollX"    # I
    .param p3, "scrollY"    # I
    .param p4, "originX"    # I
    .param p5, "originY"    # I
    .param p6, "snapshot"    # Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;IIII",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;)",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;"
        }
    .end annotation

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move-object/from16 v13, p6

    const-string v0, "actors"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 228
    move-object v0, v14

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1670
    .local v1, "$i$f$filterNot":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1671
    .local v4, "$i$f$filterNotTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v12, 0x1

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v7, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/4 v8, 0x0

    .line 229
    .local v8, "$i$a$-filterNot-MinishCapActorSpriteReader$readFrame$visualActors$1":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getKind()I

    move-result v9

    const/4 v10, 0x7

    if-ne v9, v10, :cond_1

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getId()I

    move-result v9

    const/16 v10, 0x4e

    if-ne v9, v10, :cond_1

    goto :goto_1

    :cond_1
    const/4 v12, 0x0

    .line 1671
    .end local v7    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v8    # "$i$a$-filterNot-MinishCapActorSpriteReader$readFrame$visualActors$1":I
    :goto_1
    if-nez v12, :cond_0

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1672
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterNotTo":I
    check-cast v2, Ljava/util/List;

    .line 1670
    nop

    .line 228
    .end local v0    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filterNot":I
    move-object v10, v2

    .line 231
    .local v10, "visualActors":Ljava/util/List;
    move-object v0, v10

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 232
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$$ExternalSyntheticLambda2;

    invoke-direct {v1, v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$$ExternalSyntheticLambda3;-><init>()V

    .line 233
    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 234
    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->distinct(Lkotlin/sequences/Sequence;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 235
    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v0

    .line 231
    move-object/from16 v18, v0

    .line 236
    .local v18, "directLists":Ljava/util/List;
    move-object/from16 v0, v18

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1673
    .local v1, "$i$f$filter":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1674
    .local v4, "$i$f$filterTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .restart local v6    # "element$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    .local v7, "address":J
    const/4 v9, 0x0

    .line 236
    .local v9, "$i$a$-filter-MinishCapActorSpriteReader$readFrame$missingDirectLists$1":I
    if-eqz v13, :cond_4

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v13, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-ne v11, v12, :cond_4

    move v11, v12

    goto :goto_3

    :cond_4
    const/4 v11, 0x0

    .line 1674
    .end local v7    # "address":J
    .end local v9    # "$i$a$-filter-MinishCapActorSpriteReader$readFrame$missingDirectLists$1":I
    :goto_3
    if-nez v11, :cond_3

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1675
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_5
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterTo":I
    check-cast v2, Ljava/util/List;

    .line 1673
    nop

    .line 236
    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter":I
    move-object/from16 v19, v2

    .line 237
    .local v19, "missingDirectLists":Ljava/util/List;
    nop

    .line 238
    const/16 v0, 0x141

    const/16 v8, 0xa

    if-nez v13, :cond_7

    iget-object v1, v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 239
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->snapshotRequests()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    move-object/from16 v3, v19

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1676
    .local v4, "$i$f$map":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v3, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v3

    .local v6, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1677
    .local v7, "$i$f$mapTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 1678
    .local v11, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v17, v11

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->longValue()J

    move-result-wide v20

    .local v20, "it":J
    const/16 v17, 0x0

    .line 239
    .local v17, "$i$a$-map-MinishCapActorSpriteReader$readFrame$hardware$1":I
    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v12, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    .line 1678
    .end local v17    # "$i$a$-map-MinishCapActorSpriteReader$readFrame$hardware$1":I
    .end local v20    # "it":J
    invoke-interface {v5, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/16 v8, 0xa

    const/4 v12, 0x1

    goto :goto_4

    .line 1679
    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    :cond_6
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapTo":I
    move-object v0, v5

    check-cast v0, Ljava/util/List;

    .line 1676
    nop

    .end local v3    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$map":I
    check-cast v0, Ljava/lang/Iterable;

    .line 239
    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    .line 238
    const/4 v5, 0x2

    const/4 v6, 0x0

    const-wide/16 v3, 0x0

    invoke-static/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    goto/16 :goto_6

    .line 241
    :cond_7
    invoke-interface/range {v19 .. v19}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    move-object v0, v13

    goto :goto_6

    .line 242
    :cond_8
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v13}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    move-object v2, v1

    .local v2, "$this$readFrame_u24lambda_u246":Ljava/util/HashMap;
    const/4 v3, 0x0

    .line 243
    .local v3, "$i$a$-apply-MinishCapActorSpriteReader$readFrame$hardware$2":I
    iget-object v4, v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    move-object/from16 v5, v19

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1680
    .local v6, "$i$f$map":I
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v5

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 1681
    .local v9, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_5
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_9

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 1682
    .local v12, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v17, v12

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->longValue()J

    move-result-wide v20

    .restart local v20    # "it":J
    const/16 v17, 0x0

    .line 243
    .local v17, "$i$a$-map-MinishCapActorSpriteReader$readFrame$hardware$2$1":I
    move/from16 v24, v3

    .end local v3    # "$i$a$-apply-MinishCapActorSpriteReader$readFrame$hardware$2":I
    .local v24, "$i$a$-apply-MinishCapActorSpriteReader$readFrame$hardware$2":I
    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    move-object/from16 v25, v5

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .local v25, "$this$map$iv":Ljava/lang/Iterable;
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .line 1682
    .end local v17    # "$i$a$-map-MinishCapActorSpriteReader$readFrame$hardware$2$1":I
    .end local v20    # "it":J
    invoke-interface {v7, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move/from16 v3, v24

    move-object/from16 v5, v25

    goto :goto_5

    .line 1683
    .end local v12    # "item$iv$iv":Ljava/lang/Object;
    .end local v24    # "$i$a$-apply-MinishCapActorSpriteReader$readFrame$hardware$2":I
    .end local v25    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v3    # "$i$a$-apply-MinishCapActorSpriteReader$readFrame$hardware$2":I
    .restart local v5    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_9
    move/from16 v24, v3

    move-object/from16 v25, v5

    .end local v3    # "$i$a$-apply-MinishCapActorSpriteReader$readFrame$hardware$2":I
    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    .restart local v24    # "$i$a$-apply-MinishCapActorSpriteReader$readFrame$hardware$2":I
    .restart local v25    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v5, v7

    check-cast v5, Ljava/util/List;

    .line 1680
    nop

    .line 243
    .end local v6    # "$i$f$map":I
    .end local v25    # "$this$map$iv":Ljava/lang/Iterable;
    const/4 v8, 0x2

    const/4 v9, 0x0

    const-wide/16 v6, 0x0

    invoke-static/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 244
    nop

    .line 242
    .end local v2    # "$this$readFrame_u24lambda_u246":Ljava/util/HashMap;
    .end local v24    # "$i$a$-apply-MinishCapActorSpriteReader$readFrame$hardware$2":I
    move-object v0, v1

    check-cast v0, Ljava/util/Map;

    .line 237
    :goto_6
    move-object v12, v0

    .line 246
    .local v12, "hardware":Ljava/util/Map;
    const-wide/32 v0, 0x7000000

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v12, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_a

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;-><init>(Ljava/util/Map;Ljava/util/List;)V

    return-object v0

    :cond_a
    move-object v11, v0

    .line 247
    .local v11, "oam":[B
    const-wide/32 v0, 0x5000200

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v12, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_b

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;-><init>(Ljava/util/Map;Ljava/util/List;)V

    return-object v0

    :cond_b
    move-object v9, v0

    .line 248
    .local v9, "palettes":[B
    const-wide/32 v0, 0x4000000

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v12, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_c

    const/4 v8, 0x0

    invoke-direct {v15, v0, v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u16([BI)I

    move-result v0

    and-int/lit8 v0, v0, 0x40

    if-nez v0, :cond_d

    const/4 v0, 0x1

    goto :goto_7

    :cond_c
    const/4 v8, 0x0

    :cond_d
    move v0, v8

    :goto_7
    const/4 v1, 0x1

    xor-int/2addr v0, v1

    move v6, v0

    .line 249
    .local v6, "oneDimensional":Z
    const-wide/32 v0, 0x6010000

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v12, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v24, v0

    check-cast v24, [B

    if-nez v24, :cond_e

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;-><init>(Ljava/util/Map;Ljava/util/List;)V

    return-object v0

    .line 250
    .local v24, "vramLow":[B
    :cond_e
    const-wide/32 v0, 0x6014000

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v12, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v31, v0

    check-cast v31, [B

    if-nez v31, :cond_f

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;-><init>(Ljava/util/Map;Ljava/util/List;)V

    return-object v0

    .line 251
    .local v31, "vramHigh":[B
    :cond_f
    const-wide/32 v0, 0x20000c0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v12, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, [B

    .line 252
    .local v5, "extraSprites":[B
    const-wide/32 v0, 0x3000012

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v12, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_10

    invoke-static {v0}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    invoke-direct {v15, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->u8(B)I

    move-result v0

    move v7, v0

    goto :goto_8

    :cond_10
    move v7, v8

    .line 253
    .local v7, "globalSpriteY":I
    :goto_8
    move-object/from16 v0, v18

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1684
    .local v1, "$i$f$mapNotNull":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1692
    .local v4, "$i$f$mapNotNullTo":I
    move-object/from16 v16, v3

    .local v16, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 1693
    .local v17, "$i$f$forEach":I
    invoke-interface/range {v16 .. v16}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_9
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    const/16 v38, 0x0

    if-eqz v21, :cond_13

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    .local v21, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v25, v21

    .local v25, "element$iv$iv":Ljava/lang/Object;
    const/16 v26, 0x0

    .line 1692
    .local v26, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v27, v25

    check-cast v27, Ljava/lang/Number;

    invoke-virtual/range {v27 .. v27}, Ljava/lang/Number;->longValue()J

    move-result-wide v27

    .local v27, "address":J
    const/16 v29, 0x0

    .line 254
    .local v29, "$i$a$-mapNotNull-MinishCapActorSpriteReader$readFrame$directLayouts$1":I
    invoke-static/range {v27 .. v28}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v12, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    invoke-direct {v15, v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->parseFrameLayout([B)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;

    move-result-object v8

    if-eqz v8, :cond_11

    .line 1694
    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    const/16 v30, 0x0

    .line 254
    .local v30, "$i$a$-let-MinishCapActorSpriteReader$readFrame$directLayouts$1$1":I
    move-object/from16 v32, v0

    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v32, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    invoke-static/range {v27 .. v28}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v38

    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameLayout;
    .end local v30    # "$i$a$-let-MinishCapActorSpriteReader$readFrame$directLayouts$1$1":I
    goto :goto_a

    .end local v32    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_11
    move-object/from16 v32, v0

    .line 1692
    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v27    # "address":J
    .end local v29    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$readFrame$directLayouts$1":I
    .restart local v32    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :goto_a
    if-eqz v38, :cond_12

    move-object/from16 v0, v38

    .line 1695
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v8, 0x0

    .line 1692
    .local v8, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1693
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v8    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v25    # "element$iv$iv":Ljava/lang/Object;
    .end local v26    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_12
    move-object/from16 v0, v32

    const/4 v8, 0x0

    .end local v21    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_9

    .line 1696
    .end local v32    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_13
    move-object/from16 v32, v0

    .line 1697
    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v16    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$forEach":I
    .restart local v32    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNullTo":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 1684
    nop

    .end local v1    # "$i$f$mapNotNull":I
    .end local v32    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    check-cast v0, Ljava/lang/Iterable;

    .line 255
    invoke-static {v0}, Lkotlin/collections/MapsKt;->toMap(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v3

    .line 253
    nop

    .line 256
    .local v3, "directLayouts":Ljava/util/Map;
    const v0, 0x8000

    new-array v0, v0, [B

    move-object/from16 v25, v0

    .local v25, "it":[B
    const/4 v1, 0x0

    .line 257
    .local v1, "$i$a$-also-MinishCapActorSpriteReader$readFrame$vram$1":I
    const/16 v29, 0xc

    const/16 v30, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    invoke-static/range {v24 .. v30}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 258
    const/16 v36, 0xc

    const/16 v37, 0x0

    const/16 v33, 0x4000

    const/16 v34, 0x0

    const/16 v35, 0x0

    move-object/from16 v32, v25

    invoke-static/range {v31 .. v37}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 259
    nop

    .line 256
    .end local v1    # "$i$a$-also-MinishCapActorSpriteReader$readFrame$vram$1":I
    .end local v25    # "it":[B
    move-object v8, v0

    .line 261
    .local v8, "vram":[B
    move-object v0, v10

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$associateWith$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1698
    .local v1, "$i$f$associateWith":I
    new-instance v2, Ljava/util/LinkedHashMap;

    const/16 v4, 0xa

    invoke-static {v0, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v16

    invoke-static/range {v16 .. v16}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v4

    move-object/from16 v16, v12

    .end local v12    # "hardware":Ljava/util/Map;
    .local v16, "hardware":Ljava/util/Map;
    const/16 v12, 0x10

    invoke-static {v4, v12}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 1699
    .local v2, "result$iv":Ljava/util/LinkedHashMap;
    move-object v4, v0

    .local v4, "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 1700
    .local v17, "$i$f$associateWithTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_b
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_14

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 1701
    .local v12, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v25, v0

    .end local v0    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .local v25, "$this$associateWith$iv":Ljava/lang/Iterable;
    move-object v0, v2

    check-cast v0, Ljava/util/Map;

    move/from16 v26, v1

    .end local v1    # "$i$f$associateWith":I
    .local v26, "$i$f$associateWith":I
    move-object v1, v12

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/16 v27, 0x0

    .line 261
    .local v27, "$i$a$-associateWith-MinishCapActorSpriteReader$readFrame$extrasByActor$1":I
    invoke-direct {v15, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->parseExtraParts(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;[B)Ljava/util/List;

    move-result-object v1

    .line 1701
    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v27    # "$i$a$-associateWith-MinishCapActorSpriteReader$readFrame$extrasByActor$1":I
    invoke-interface {v0, v12, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, v25

    move/from16 v1, v26

    const/16 v12, 0x10

    goto :goto_b

    .line 1703
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    .end local v25    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .end local v26    # "$i$f$associateWith":I
    .restart local v0    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .local v1, "$i$f$associateWith":I
    :cond_14
    move-object/from16 v25, v0

    move/from16 v26, v1

    .end local v0    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$associateWith":I
    .restart local v25    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .restart local v26    # "$i$f$associateWith":I
    move-object v0, v2

    check-cast v0, Ljava/util/Map;

    .line 1699
    .end local v4    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$associateWithTo":I
    nop

    .line 261
    .end local v2    # "result$iv":Ljava/util/LinkedHashMap;
    .end local v25    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .end local v26    # "$i$f$associateWith":I
    move-object v12, v0

    .line 262
    .local v12, "extrasByActor":Ljava/util/Map;
    invoke-direct {v15, v10, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->requiredFrames(Ljava/util/List;Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    invoke-direct {v15, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->preloadFrameLayouts(Ljava/util/Set;)V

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

    .line 270
    nop

    .line 263
    move-object/from16 v0, p0

    move-object v1, v10

    move-object v2, v12

    move-object v4, v9

    move-object/from16 v20, v5

    .end local v5    # "extraSprites":[B
    .local v20, "extraSprites":[B
    move v5, v6

    move v14, v6

    .end local v6    # "oneDimensional":Z
    .local v14, "oneDimensional":Z
    move-object v6, v8

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->buildActorBitmaps(Ljava/util/List;Ljava/util/Map;Ljava/util/Map;[BZ[BI)Ljava/util/Map;

    move-result-object v0

    .line 271
    invoke-static {v0}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 263
    nop

    .line 272
    .local v0, "exactActorBitmaps":Ljava/util/Map;
    invoke-direct {v15, v10, v9, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->renderDormantNpcs(Ljava/util/List;[BZ)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 274
    invoke-direct {v15, v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->parseOam([B)Ljava/util/List;

    move-result-object v1

    .line 275
    .local v1, "parsedEntries":Ljava/util/List;
    move-object v2, v10

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$associateWith$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1704
    .local v4, "$i$f$associateWith":I
    new-instance v5, Ljava/util/LinkedHashMap;

    const/16 v6, 0xa

    invoke-static {v2, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v17

    invoke-static/range {v17 .. v17}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v6

    move-object/from16 v25, v3

    const/16 v3, 0x10

    .end local v3    # "directLayouts":Ljava/util/Map;
    .local v25, "directLayouts":Ljava/util/Map;
    invoke-static {v6, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/LinkedHashMap;-><init>(I)V

    move-object v3, v5

    .line 1705
    .local v3, "result$iv":Ljava/util/LinkedHashMap;
    move-object v5, v2

    .local v5, "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1706
    .local v6, "$i$f$associateWithTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_c
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v26

    if-eqz v26, :cond_15

    move-object/from16 v26, v2

    .end local v2    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .local v26, "$this$associateWith$iv":Ljava/lang/Iterable;
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1707
    .local v2, "element$iv$iv":Ljava/lang/Object;
    move/from16 v27, v4

    .end local v4    # "$i$f$associateWith":I
    .local v27, "$i$f$associateWith":I
    move-object v4, v3

    check-cast v4, Ljava/util/Map;

    move-object/from16 v28, v2

    check-cast v28, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v28, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/16 v29, 0x0

    .line 276
    .local v29, "$i$a$-associateWith-MinishCapActorSpriteReader$readFrame$screenActors$1":I
    invoke-virtual/range {v28 .. v28}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getX()I

    move-result v30

    add-int v30, p4, v30

    invoke-virtual/range {v28 .. v28}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteOffsetX()I

    move-result v32

    add-int v30, v30, v32

    sub-int v30, v30, p2

    move-object/from16 v32, v5

    .end local v5    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .local v32, "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 277
    invoke-virtual/range {v28 .. v28}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getY()I

    move-result v30

    add-int v30, p5, v30

    invoke-virtual/range {v28 .. v28}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getZ()I

    move-result v33

    add-int v30, v30, v33

    invoke-virtual/range {v28 .. v28}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteOffsetY()I

    move-result v33

    add-int v30, v30, v33

    sub-int v30, v30, p3

    move/from16 v33, v6

    .end local v6    # "$i$f$associateWithTo":I
    .local v33, "$i$f$associateWithTo":I
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 276
    invoke-static {v5, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    .line 277
    nop

    .line 1707
    .end local v28    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v29    # "$i$a$-associateWith-MinishCapActorSpriteReader$readFrame$screenActors$1":I
    invoke-interface {v4, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, v26

    move/from16 v4, v27

    move-object/from16 v5, v32

    move/from16 v6, v33

    goto :goto_c

    .line 1709
    .end local v26    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .end local v27    # "$i$f$associateWith":I
    .end local v32    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .end local v33    # "$i$f$associateWithTo":I
    .local v2, "$this$associateWith$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$f$associateWith":I
    .restart local v5    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$associateWithTo":I
    :cond_15
    move-object/from16 v26, v2

    move/from16 v27, v4

    move-object/from16 v32, v5

    move/from16 v33, v6

    .end local v2    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$associateWith":I
    .end local v5    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$associateWithTo":I
    .restart local v26    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .restart local v27    # "$i$f$associateWith":I
    .restart local v32    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .restart local v33    # "$i$f$associateWithTo":I
    move-object v2, v3

    check-cast v2, Ljava/util/Map;

    .line 1705
    .end local v32    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .end local v33    # "$i$f$associateWithTo":I
    nop

    .line 275
    .end local v3    # "result$iv":Ljava/util/LinkedHashMap;
    .end local v26    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .end local v27    # "$i$f$associateWith":I
    nop

    .line 283
    .local v2, "screenActors":Ljava/util/Map;
    move-object v3, v2

    .local v3, "$this$filterKeys$iv":Ljava/util/Map;
    const/4 v4, 0x0

    .line 1710
    .local v4, "$i$f$filterKeys":I
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1711
    .local v5, "result$iv":Ljava/util/LinkedHashMap;
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_d
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_18

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/util/Map$Entry;

    .line 1712
    .local v17, "entry$iv":Ljava/util/Map$Entry;
    invoke-interface/range {v17 .. v17}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v26

    check-cast v26, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v26, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/16 v27, 0x0

    .line 284
    .local v27, "$i$a$-filterKeys-MinishCapActorSpriteReader$readFrame$drawableScreenActors$1":I
    invoke-virtual/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getGraphicsInitialized()Z

    move-result v28

    if-eqz v28, :cond_16

    invoke-virtual/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getDrawMode()I

    move-result v28

    if-eqz v28, :cond_16

    const/16 v26, 0x1

    goto :goto_e

    :cond_16
    const/16 v26, 0x0

    .line 1712
    .end local v26    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v27    # "$i$a$-filterKeys-MinishCapActorSpriteReader$readFrame$drawableScreenActors$1":I
    :goto_e
    if-eqz v26, :cond_17

    .line 1713
    move-object/from16 v26, v3

    .end local v3    # "$this$filterKeys$iv":Ljava/util/Map;
    .local v26, "$this$filterKeys$iv":Ljava/util/Map;
    invoke-interface/range {v17 .. v17}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    move/from16 v27, v4

    .end local v4    # "$i$f$filterKeys":I
    .local v27, "$i$f$filterKeys":I
    invoke-interface/range {v17 .. v17}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v5, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v3, v26

    move/from16 v4, v27

    goto :goto_d

    .line 1712
    .end local v26    # "$this$filterKeys$iv":Ljava/util/Map;
    .end local v27    # "$i$f$filterKeys":I
    .restart local v3    # "$this$filterKeys$iv":Ljava/util/Map;
    .restart local v4    # "$i$f$filterKeys":I
    :cond_17
    move-object/from16 v26, v3

    move/from16 v27, v4

    .end local v3    # "$this$filterKeys$iv":Ljava/util/Map;
    .end local v4    # "$i$f$filterKeys":I
    .restart local v26    # "$this$filterKeys$iv":Ljava/util/Map;
    .restart local v27    # "$i$f$filterKeys":I
    goto :goto_d

    .line 1716
    .end local v17    # "entry$iv":Ljava/util/Map$Entry;
    .end local v26    # "$this$filterKeys$iv":Ljava/util/Map;
    .end local v27    # "$i$f$filterKeys":I
    .restart local v3    # "$this$filterKeys$iv":Ljava/util/Map;
    .restart local v4    # "$i$f$filterKeys":I
    :cond_18
    move-object/from16 v26, v3

    move/from16 v27, v4

    .end local v3    # "$this$filterKeys$iv":Ljava/util/Map;
    .end local v4    # "$i$f$filterKeys":I
    .restart local v26    # "$this$filterKeys$iv":Ljava/util/Map;
    .restart local v27    # "$i$f$filterKeys":I
    move-object v3, v5

    check-cast v3, Ljava/util/Map;

    .line 283
    .end local v5    # "result$iv":Ljava/util/LinkedHashMap;
    .end local v26    # "$this$filterKeys$iv":Ljava/util/Map;
    .end local v27    # "$i$f$filterKeys":I
    nop

    .line 286
    .local v3, "drawableScreenActors":Ljava/util/Map;
    move-object v4, v1

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$associateWith$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1717
    .local v5, "$i$f$associateWith":I
    new-instance v6, Ljava/util/LinkedHashMap;

    move/from16 v17, v5

    const/16 v5, 0xa

    .end local v5    # "$i$f$associateWith":I
    .local v17, "$i$f$associateWith":I
    invoke-static {v4, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-static {v5}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v5

    move/from16 v23, v7

    const/16 v7, 0x10

    .end local v7    # "globalSpriteY":I
    .local v23, "globalSpriteY":I
    invoke-static {v5, v7}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    invoke-direct {v6, v5}, Ljava/util/LinkedHashMap;-><init>(I)V

    move-object v5, v6

    .line 1718
    .local v5, "result$iv":Ljava/util/LinkedHashMap;
    move-object v6, v4

    .local v6, "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1719
    .local v7, "$i$f$associateWithTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_f
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v26

    if-eqz v26, :cond_21

    move-object/from16 v26, v4

    .end local v4    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .local v26, "$this$associateWith$iv":Ljava/lang/Iterable;
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1720
    .local v4, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v27, v6

    .end local v6    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .local v27, "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    move-object v6, v5

    check-cast v6, Ljava/util/Map;

    move/from16 v28, v7

    .end local v7    # "$i$f$associateWithTo":I
    .local v28, "$i$f$associateWithTo":I
    move-object v7, v4

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;

    .local v7, "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    const/16 v29, 0x0

    .line 287
    .local v29, "$i$a$-associateWith-MinishCapActorSpriteReader$readFrame$ownerByEntry$1":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getAffine()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;

    move-result-object v30

    if-nez v30, :cond_19

    .line 288
    invoke-static {v3}, Lkotlin/collections/MapsKt;->asSequence(Ljava/util/Map;)Lkotlin/sequences/Sequence;

    move-result-object v30

    move-object/from16 v32, v3

    move-object/from16 v3, v30

    move-object/from16 v30, v8

    goto :goto_10

    .line 294
    :cond_19
    move-object/from16 v30, v8

    .end local v8    # "vram":[B
    .local v30, "vram":[B
    invoke-static {v3}, Lkotlin/collections/MapsKt;->asSequence(Ljava/util/Map;)Lkotlin/sequences/Sequence;

    move-result-object v8

    move-object/from16 v32, v3

    .end local v3    # "drawableScreenActors":Ljava/util/Map;
    .local v32, "drawableScreenActors":Ljava/util/Map;
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$$ExternalSyntheticLambda4;

    invoke-direct {v3, v15, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;)V

    invoke-static {v8, v3}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v3

    .line 287
    :goto_10
    nop

    .line 300
    .local v3, "candidates":Lkotlin/sequences/Sequence;
    nop

    .line 301
    nop

    .line 298
    nop

    .line 299
    move-object v8, v3

    .local v8, "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    const/16 v33, 0x0

    .line 1721
    .local v33, "$i$f$minByOrNull":I
    invoke-interface {v8}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v34

    .line 1722
    .local v34, "iterator$iv":Ljava/util/Iterator;
    invoke-interface/range {v34 .. v34}, Ljava/util/Iterator;->hasNext()Z

    move-result v35

    if-nez v35, :cond_1a

    move-object/from16 v41, v3

    move-object/from16 v43, v9

    move-object/from16 v44, v11

    move-object/from16 v35, v38

    goto/16 :goto_12

    .line 1723
    :cond_1a
    invoke-interface/range {v34 .. v34}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v35

    .line 1724
    .local v35, "minElem$iv":Ljava/lang/Object;
    invoke-interface/range {v34 .. v34}, Ljava/util/Iterator;->hasNext()Z

    move-result v36

    if-nez v36, :cond_1b

    move-object/from16 v41, v3

    move-object/from16 v43, v9

    move-object/from16 v44, v11

    goto :goto_12

    .line 1725
    :cond_1b
    move-object/from16 v36, v35

    check-cast v36, Ljava/util/Map$Entry;

    const/16 v37, 0x0

    .line 299
    .local v37, "$i$a$-minByOrNull-MinishCapActorSpriteReader$readFrame$ownerByEntry$1$1":I
    invoke-interface/range {v36 .. v36}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v36

    check-cast v36, Lkotlin/Pair;

    .local v36, "point":Lkotlin/Pair;
    invoke-virtual/range {v36 .. v36}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v40

    check-cast v40, Ljava/lang/Number;

    move-object/from16 v41, v3

    .end local v3    # "candidates":Lkotlin/sequences/Sequence;
    .local v41, "candidates":Lkotlin/sequences/Sequence;
    invoke-virtual/range {v40 .. v40}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual/range {v36 .. v36}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v40

    check-cast v40, Ljava/lang/Number;

    move-object/from16 v42, v8

    .end local v8    # "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    .local v42, "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    invoke-virtual/range {v40 .. v40}, Ljava/lang/Number;->intValue()I

    move-result v8

    invoke-direct {v15, v7, v3, v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->distanceTo(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;II)I

    move-result v3

    .line 1725
    .end local v36    # "point":Lkotlin/Pair;
    .end local v37    # "$i$a$-minByOrNull-MinishCapActorSpriteReader$readFrame$ownerByEntry$1$1":I
    nop

    .line 1727
    .local v3, "minValue$iv":I
    :goto_11
    invoke-interface/range {v34 .. v34}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 1728
    .local v8, "e$iv":Ljava/lang/Object;
    move-object/from16 v36, v8

    check-cast v36, Ljava/util/Map$Entry;

    const/16 v37, 0x0

    .line 299
    .restart local v37    # "$i$a$-minByOrNull-MinishCapActorSpriteReader$readFrame$ownerByEntry$1$1":I
    invoke-interface/range {v36 .. v36}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v36

    check-cast v36, Lkotlin/Pair;

    .restart local v36    # "point":Lkotlin/Pair;
    invoke-virtual/range {v36 .. v36}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v40

    check-cast v40, Ljava/lang/Number;

    move-object/from16 v43, v9

    .end local v9    # "palettes":[B
    .local v43, "palettes":[B
    invoke-virtual/range {v40 .. v40}, Ljava/lang/Number;->intValue()I

    move-result v9

    invoke-virtual/range {v36 .. v36}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v40

    check-cast v40, Ljava/lang/Number;

    move-object/from16 v44, v11

    .end local v11    # "oam":[B
    .local v44, "oam":[B
    invoke-virtual/range {v40 .. v40}, Ljava/lang/Number;->intValue()I

    move-result v11

    invoke-direct {v15, v7, v9, v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->distanceTo(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;II)I

    move-result v9

    .line 1728
    .end local v36    # "point":Lkotlin/Pair;
    .end local v37    # "$i$a$-minByOrNull-MinishCapActorSpriteReader$readFrame$ownerByEntry$1$1":I
    nop

    .line 1729
    .local v9, "v$iv":I
    if-le v3, v9, :cond_1c

    .line 1730
    move-object v11, v8

    .line 1731
    .end local v35    # "minElem$iv":Ljava/lang/Object;
    .local v11, "minElem$iv":Ljava/lang/Object;
    move v3, v9

    move-object/from16 v35, v11

    .line 1733
    .end local v8    # "e$iv":Ljava/lang/Object;
    .end local v9    # "v$iv":I
    .end local v11    # "minElem$iv":Ljava/lang/Object;
    .restart local v35    # "minElem$iv":Ljava/lang/Object;
    :cond_1c
    invoke-interface/range {v34 .. v34}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_20

    .line 1734
    nop

    .line 299
    .end local v3    # "minValue$iv":I
    .end local v33    # "$i$f$minByOrNull":I
    .end local v34    # "iterator$iv":Ljava/util/Iterator;
    .end local v35    # "minElem$iv":Ljava/lang/Object;
    .end local v42    # "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    :goto_12
    check-cast v35, Ljava/util/Map$Entry;

    .line 300
    if-eqz v35, :cond_1f

    .line 298
    nop

    .line 300
    move-object/from16 v3, v35

    .line 1694
    .local v3, "it":Ljava/util/Map$Entry;
    const/4 v8, 0x0

    .line 300
    .local v8, "$i$a$-takeIf-MinishCapActorSpriteReader$readFrame$ownerByEntry$1$2":I
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lkotlin/Pair;

    invoke-virtual {v9}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lkotlin/Pair;

    invoke-virtual {v11}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    invoke-direct {v15, v7, v9, v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->distanceTo(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;II)I

    move-result v9

    const/16 v11, 0x2a

    if-gt v9, v11, :cond_1d

    const/4 v3, 0x1

    goto :goto_13

    :cond_1d
    const/4 v3, 0x0

    .end local v3    # "it":Ljava/util/Map$Entry;
    .end local v8    # "$i$a$-takeIf-MinishCapActorSpriteReader$readFrame$ownerByEntry$1$2":I
    :goto_13
    if-eqz v3, :cond_1e

    goto :goto_14

    :cond_1e
    move-object/from16 v35, v38

    .line 301
    :goto_14
    if-eqz v35, :cond_1f

    .line 298
    nop

    .line 301
    invoke-interface/range {v35 .. v35}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    goto :goto_15

    .line 300
    :cond_1f
    move-object/from16 v3, v38

    .line 301
    :goto_15
    nop

    .line 1720
    .end local v7    # "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    .end local v29    # "$i$a$-associateWith-MinishCapActorSpriteReader$readFrame$ownerByEntry$1":I
    .end local v41    # "candidates":Lkotlin/sequences/Sequence;
    invoke-interface {v6, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v4, v26

    move-object/from16 v6, v27

    move/from16 v7, v28

    move-object/from16 v8, v30

    move-object/from16 v3, v32

    move-object/from16 v9, v43

    move-object/from16 v11, v44

    goto/16 :goto_f

    .line 1733
    .local v3, "minValue$iv":I
    .restart local v7    # "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    .restart local v29    # "$i$a$-associateWith-MinishCapActorSpriteReader$readFrame$ownerByEntry$1":I
    .restart local v33    # "$i$f$minByOrNull":I
    .restart local v34    # "iterator$iv":Ljava/util/Iterator;
    .restart local v35    # "minElem$iv":Ljava/lang/Object;
    .restart local v41    # "candidates":Lkotlin/sequences/Sequence;
    .restart local v42    # "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    :cond_20
    move-object/from16 v9, v43

    move-object/from16 v11, v44

    goto/16 :goto_11

    .line 1735
    .end local v26    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .end local v27    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .end local v28    # "$i$f$associateWithTo":I
    .end local v29    # "$i$a$-associateWith-MinishCapActorSpriteReader$readFrame$ownerByEntry$1":I
    .end local v30    # "vram":[B
    .end local v32    # "drawableScreenActors":Ljava/util/Map;
    .end local v33    # "$i$f$minByOrNull":I
    .end local v34    # "iterator$iv":Ljava/util/Iterator;
    .end local v35    # "minElem$iv":Ljava/lang/Object;
    .end local v41    # "candidates":Lkotlin/sequences/Sequence;
    .end local v42    # "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    .end local v43    # "palettes":[B
    .end local v44    # "oam":[B
    .local v3, "drawableScreenActors":Ljava/util/Map;
    .local v4, "$this$associateWith$iv":Ljava/lang/Iterable;
    .restart local v6    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .local v7, "$i$f$associateWithTo":I
    .local v8, "vram":[B
    .local v9, "palettes":[B
    .local v11, "oam":[B
    :cond_21
    move-object/from16 v32, v3

    move-object/from16 v26, v4

    move-object/from16 v27, v6

    move/from16 v28, v7

    move-object/from16 v30, v8

    move-object/from16 v43, v9

    move-object/from16 v44, v11

    .end local v3    # "drawableScreenActors":Ljava/util/Map;
    .end local v4    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .end local v6    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$associateWithTo":I
    .end local v8    # "vram":[B
    .end local v9    # "palettes":[B
    .end local v11    # "oam":[B
    .restart local v26    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .restart local v27    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .restart local v28    # "$i$f$associateWithTo":I
    .restart local v30    # "vram":[B
    .restart local v32    # "drawableScreenActors":Ljava/util/Map;
    .restart local v43    # "palettes":[B
    .restart local v44    # "oam":[B
    move-object v3, v5

    check-cast v3, Ljava/util/Map;

    .line 1718
    .end local v27    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .end local v28    # "$i$f$associateWithTo":I
    nop

    .line 286
    .end local v5    # "result$iv":Ljava/util/LinkedHashMap;
    .end local v17    # "$i$f$associateWith":I
    .end local v26    # "$this$associateWith$iv":Ljava/lang/Iterable;
    nop

    .line 303
    .local v3, "ownerByEntry":Ljava/util/Map;
    move-object v4, v1

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1736
    .local v5, "$i$f$filter":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 1737
    .local v8, "$i$f$filterTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_16
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_27

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object/from16 v21, v1

    .end local v1    # "parsedEntries":Ljava/util/List;
    .local v11, "element$iv$iv":Ljava/lang/Object;
    .local v21, "parsedEntries":Ljava/util/List;
    move-object v1, v11

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;

    .local v1, "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    const/16 v17, 0x0

    .line 304
    .local v17, "$i$a$-filter-MinishCapActorSpriteReader$readFrame$entries$1":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getAffine()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$AffineMatrix;

    move-result-object v26

    if-nez v26, :cond_23

    .line 305
    invoke-direct {v15, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->isHudPiece(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;)Z

    move-result v26

    if-nez v26, :cond_22

    move-object/from16 v26, v1

    move-object/from16 v27, v4

    const/4 v1, 0x1

    const/16 v22, 0x1

    goto :goto_17

    :cond_22
    move-object/from16 v26, v1

    move-object/from16 v27, v4

    const/4 v1, 0x1

    const/16 v22, 0x0

    goto :goto_17

    .line 307
    :cond_23
    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v26

    move-object/from16 v27, v4

    .end local v4    # "$this$filter$iv":Ljava/lang/Iterable;
    .local v27, "$this$filter$iv":Ljava/lang/Iterable;
    move-object/from16 v4, v26

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    if-eqz v4, :cond_24

    invoke-direct {v15, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->ownsTrackedAffineEntry(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;)Z

    move-result v4

    move-object/from16 v26, v1

    const/4 v1, 0x1

    .end local v1    # "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    .local v26, "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    if-ne v4, v1, :cond_25

    move/from16 v22, v1

    goto :goto_17

    .end local v26    # "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    .restart local v1    # "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    :cond_24
    move-object/from16 v26, v1

    const/4 v1, 0x1

    .end local v1    # "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    .restart local v26    # "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    :cond_25
    const/16 v22, 0x0

    .line 308
    :goto_17
    nop

    .line 1737
    .end local v17    # "$i$a$-filter-MinishCapActorSpriteReader$readFrame$entries$1":I
    .end local v26    # "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    if-eqz v22, :cond_26

    invoke-interface {v6, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_26
    move-object/from16 v1, v21

    move-object/from16 v4, v27

    goto :goto_16

    .line 1738
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    .end local v21    # "parsedEntries":Ljava/util/List;
    .end local v27    # "$this$filter$iv":Ljava/lang/Iterable;
    .local v1, "parsedEntries":Ljava/util/List;
    .restart local v4    # "$this$filter$iv":Ljava/lang/Iterable;
    :cond_27
    move-object/from16 v21, v1

    move-object/from16 v27, v4

    const/4 v1, 0x1

    .end local v1    # "parsedEntries":Ljava/util/List;
    .end local v4    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$filterTo":I
    .restart local v21    # "parsedEntries":Ljava/util/List;
    .restart local v27    # "$this$filter$iv":Ljava/lang/Iterable;
    move-object v4, v6

    check-cast v4, Ljava/util/List;

    .line 1736
    nop

    .line 303
    .end local v5    # "$i$f$filter":I
    .end local v27    # "$this$filter$iv":Ljava/lang/Iterable;
    nop

    .line 310
    .local v4, "entries":Ljava/util/List;
    invoke-static {v0}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v5

    .line 314
    .local v5, "actorBitmaps":Ljava/util/Map;
    move-object v6, v10

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1739
    .local v7, "$i$f$forEach":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v22

    :goto_18
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_30

    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v26

    .local v26, "element$iv":Ljava/lang/Object;
    move-object/from16 v11, v26

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v11, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/16 v27, 0x0

    .line 315
    .local v27, "$i$a$-forEach-MinishCapActorSpriteReader$readFrame$1":I
    invoke-static {v2, v11}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v28, v8

    check-cast v28, Lkotlin/Pair;

    .line 316
    .local v28, "screenPoint":Lkotlin/Pair;
    invoke-virtual/range {v28 .. v28}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    const/16 v9, -0x2a

    if-gt v9, v8, :cond_28

    const/16 v1, 0x11b

    if-ge v8, v1, :cond_28

    const/4 v1, 0x1

    goto :goto_19

    :cond_28
    const/4 v1, 0x0

    :goto_19
    if-eqz v1, :cond_2e

    .line 317
    invoke-virtual/range {v28 .. v28}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-gt v9, v1, :cond_29

    const/16 v8, 0xcb

    if-ge v1, v8, :cond_29

    const/4 v1, 0x1

    goto :goto_1a

    :cond_29
    const/4 v1, 0x0

    :goto_1a
    if-eqz v1, :cond_2d

    .line 328
    nop

    .line 318
    nop

    .line 319
    nop

    .line 320
    move-object v1, v4

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 1740
    .local v8, "$i$f$filter":I
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/Collection;

    .local v9, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v29, v1

    .local v29, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/16 v33, 0x0

    .line 1741
    .local v33, "$i$f$filterTo":I
    invoke-interface/range {v29 .. v29}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v34

    :goto_1b
    invoke-interface/range {v34 .. v34}, Ljava/util/Iterator;->hasNext()Z

    move-result v35

    if-eqz v35, :cond_2c

    move-object/from16 v35, v0

    .end local v0    # "exactActorBitmaps":Ljava/util/Map;
    .local v35, "exactActorBitmaps":Ljava/util/Map;
    invoke-interface/range {v34 .. v34}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v36, v1

    .end local v1    # "$this$filter$iv":Ljava/lang/Iterable;
    .local v0, "element$iv$iv":Ljava/lang/Object;
    .local v36, "$this$filter$iv":Ljava/lang/Iterable;
    move-object v1, v0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;

    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    const/16 v37, 0x0

    .line 320
    .local v37, "$i$a$-filter-MinishCapActorSpriteReader$readFrame$1$1":I
    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v40

    check-cast v40, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    if-eqz v40, :cond_2a

    invoke-virtual/range {v40 .. v40}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v40

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v45

    cmp-long v40, v40, v45

    if-nez v40, :cond_2a

    const/4 v1, 0x1

    goto :goto_1c

    :cond_2a
    const/4 v1, 0x0

    .line 1741
    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    .end local v37    # "$i$a$-filter-MinishCapActorSpriteReader$readFrame$1$1":I
    :goto_1c
    if-eqz v1, :cond_2b

    invoke-interface {v9, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_2b
    move-object/from16 v0, v35

    move-object/from16 v1, v36

    goto :goto_1b

    .line 1742
    .end local v35    # "exactActorBitmaps":Ljava/util/Map;
    .end local v36    # "$this$filter$iv":Ljava/lang/Iterable;
    .local v0, "exactActorBitmaps":Ljava/util/Map;
    .local v1, "$this$filter$iv":Ljava/lang/Iterable;
    :cond_2c
    move-object/from16 v35, v0

    move-object/from16 v36, v1

    .end local v0    # "exactActorBitmaps":Ljava/util/Map;
    .end local v1    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v9    # "destination$iv$iv":Ljava/util/Collection;
    .end local v29    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v33    # "$i$f$filterTo":I
    .restart local v35    # "exactActorBitmaps":Ljava/util/Map;
    .restart local v36    # "$this$filter$iv":Ljava/lang/Iterable;
    move-object v0, v9

    check-cast v0, Ljava/util/List;

    .line 1740
    nop

    .line 320
    .end local v8    # "$i$f$filter":I
    .end local v36    # "$this$filter$iv":Ljava/lang/Iterable;
    nop

    .line 321
    nop

    .line 322
    nop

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

    .line 318
    move-object/from16 v1, v30

    const/16 v29, 0x0

    .end local v30    # "vram":[B
    .local v1, "vram":[B
    move-object/from16 v8, p0

    move-object/from16 v30, v43

    .end local v43    # "palettes":[B
    .local v30, "palettes":[B
    move-object v9, v11

    move-object/from16 v33, v10

    .end local v10    # "visualActors":Ljava/util/List;
    .local v33, "visualActors":Ljava/util/List;
    move-object v10, v0

    move/from16 v34, v29

    move-object/from16 v0, v44

    move-object/from16 v29, v11

    .end local v11    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v44    # "oam":[B
    .local v0, "oam":[B
    .local v29, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    move/from16 v11, p2

    move-object/from16 v37, v12

    move-object/from16 v36, v16

    const/16 v39, 0x1

    .end local v12    # "extrasByActor":Ljava/util/Map;
    .end local v16    # "hardware":Ljava/util/Map;
    .local v36, "hardware":Ljava/util/Map;
    .local v37, "extrasByActor":Ljava/util/Map;
    move/from16 v12, p3

    move/from16 v13, p4

    move/from16 v40, v14

    .end local v14    # "oneDimensional":Z
    .local v40, "oneDimensional":Z
    move/from16 v14, p5

    move-object v0, v15

    .end local v0    # "oam":[B
    .restart local v44    # "oam":[B
    move-object/from16 v15, v30

    move/from16 v16, v40

    move-object/from16 v17, v1

    invoke-direct/range {v8 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->renderLiveActor(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Ljava/util/List;IIII[BZ[B)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-result-object v8

    .line 328
    if-eqz v8, :cond_2f

    .line 318
    nop

    .line 328
    nop

    .line 1694
    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    const/4 v9, 0x0

    .line 328
    .local v9, "$i$a$-let-MinishCapActorSpriteReader$readFrame$1$2":I
    invoke-virtual/range {v29 .. v29}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v5, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .end local v9    # "$i$a$-let-MinishCapActorSpriteReader$readFrame$1$2":I
    sget-object v8, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    sget-object v8, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_1d

    .line 317
    .end local v1    # "vram":[B
    .end local v29    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v33    # "visualActors":Ljava/util/List;
    .end local v35    # "exactActorBitmaps":Ljava/util/Map;
    .end local v36    # "hardware":Ljava/util/Map;
    .end local v37    # "extrasByActor":Ljava/util/Map;
    .end local v40    # "oneDimensional":Z
    .local v0, "exactActorBitmaps":Ljava/util/Map;
    .restart local v10    # "visualActors":Ljava/util/List;
    .restart local v11    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .restart local v12    # "extrasByActor":Ljava/util/Map;
    .restart local v14    # "oneDimensional":Z
    .restart local v16    # "hardware":Ljava/util/Map;
    .local v30, "vram":[B
    .restart local v43    # "palettes":[B
    :cond_2d
    move-object/from16 v35, v0

    move-object/from16 v33, v10

    move-object/from16 v29, v11

    move-object/from16 v37, v12

    move/from16 v40, v14

    move-object v0, v15

    move-object/from16 v36, v16

    move-object/from16 v1, v30

    move-object/from16 v30, v43

    const/16 v34, 0x0

    const/16 v39, 0x1

    .end local v0    # "exactActorBitmaps":Ljava/util/Map;
    .end local v10    # "visualActors":Ljava/util/List;
    .end local v11    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v12    # "extrasByActor":Ljava/util/Map;
    .end local v14    # "oneDimensional":Z
    .end local v16    # "hardware":Ljava/util/Map;
    .end local v43    # "palettes":[B
    .restart local v1    # "vram":[B
    .restart local v29    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .local v30, "palettes":[B
    .restart local v33    # "visualActors":Ljava/util/List;
    .restart local v35    # "exactActorBitmaps":Ljava/util/Map;
    .restart local v36    # "hardware":Ljava/util/Map;
    .restart local v37    # "extrasByActor":Ljava/util/Map;
    .restart local v40    # "oneDimensional":Z
    goto :goto_1d

    .line 316
    .end local v1    # "vram":[B
    .end local v29    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v33    # "visualActors":Ljava/util/List;
    .end local v35    # "exactActorBitmaps":Ljava/util/Map;
    .end local v36    # "hardware":Ljava/util/Map;
    .end local v37    # "extrasByActor":Ljava/util/Map;
    .end local v40    # "oneDimensional":Z
    .restart local v0    # "exactActorBitmaps":Ljava/util/Map;
    .restart local v10    # "visualActors":Ljava/util/List;
    .restart local v11    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .restart local v12    # "extrasByActor":Ljava/util/Map;
    .restart local v14    # "oneDimensional":Z
    .restart local v16    # "hardware":Ljava/util/Map;
    .local v30, "vram":[B
    .restart local v43    # "palettes":[B
    :cond_2e
    move-object/from16 v35, v0

    move-object/from16 v33, v10

    move-object/from16 v29, v11

    move-object/from16 v37, v12

    move/from16 v40, v14

    move-object v0, v15

    move-object/from16 v36, v16

    move-object/from16 v1, v30

    move-object/from16 v30, v43

    const/16 v34, 0x0

    const/16 v39, 0x1

    .line 330
    .end local v0    # "exactActorBitmaps":Ljava/util/Map;
    .end local v10    # "visualActors":Ljava/util/List;
    .end local v11    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v12    # "extrasByActor":Ljava/util/Map;
    .end local v14    # "oneDimensional":Z
    .end local v16    # "hardware":Ljava/util/Map;
    .end local v43    # "palettes":[B
    .restart local v1    # "vram":[B
    .restart local v29    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .local v30, "palettes":[B
    .restart local v33    # "visualActors":Ljava/util/List;
    .restart local v35    # "exactActorBitmaps":Ljava/util/Map;
    .restart local v36    # "hardware":Ljava/util/Map;
    .restart local v37    # "extrasByActor":Ljava/util/Map;
    .restart local v40    # "oneDimensional":Z
    :cond_2f
    :goto_1d
    nop

    .line 1739
    .end local v27    # "$i$a$-forEach-MinishCapActorSpriteReader$readFrame$1":I
    .end local v28    # "screenPoint":Lkotlin/Pair;
    .end local v29    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    move-object/from16 v13, p6

    move-object v15, v0

    move-object/from16 v43, v30

    move-object/from16 v10, v33

    move-object/from16 v0, v35

    move-object/from16 v16, v36

    move-object/from16 v12, v37

    move/from16 v14, v40

    move-object/from16 v30, v1

    move/from16 v1, v39

    .end local v26    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_18

    .line 1743
    .end local v1    # "vram":[B
    .end local v33    # "visualActors":Ljava/util/List;
    .end local v35    # "exactActorBitmaps":Ljava/util/Map;
    .end local v36    # "hardware":Ljava/util/Map;
    .end local v37    # "extrasByActor":Ljava/util/Map;
    .end local v40    # "oneDimensional":Z
    .restart local v0    # "exactActorBitmaps":Ljava/util/Map;
    .restart local v10    # "visualActors":Ljava/util/List;
    .restart local v12    # "extrasByActor":Ljava/util/Map;
    .restart local v14    # "oneDimensional":Z
    .restart local v16    # "hardware":Ljava/util/Map;
    .local v30, "vram":[B
    .restart local v43    # "palettes":[B
    :cond_30
    move-object/from16 v35, v0

    move-object/from16 v33, v10

    move-object/from16 v37, v12

    move/from16 v40, v14

    move-object v0, v15

    move-object/from16 v36, v16

    move-object/from16 v1, v30

    move-object/from16 v30, v43

    .line 331
    .end local v0    # "exactActorBitmaps":Ljava/util/Map;
    .end local v6    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEach":I
    .end local v10    # "visualActors":Ljava/util/List;
    .end local v12    # "extrasByActor":Ljava/util/Map;
    .end local v14    # "oneDimensional":Z
    .end local v16    # "hardware":Ljava/util/Map;
    .end local v43    # "palettes":[B
    .restart local v1    # "vram":[B
    .local v30, "palettes":[B
    .restart local v33    # "visualActors":Ljava/util/List;
    .restart local v35    # "exactActorBitmaps":Ljava/util/Map;
    .restart local v36    # "hardware":Ljava/util/Map;
    .restart local v37    # "extrasByActor":Ljava/util/Map;
    .restart local v40    # "oneDimensional":Z
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->asReversed(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1744
    .local v7, "$i$f$mapNotNull":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v6

    .local v9, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 1752
    .local v10, "$i$f$mapNotNullTo":I
    move-object v11, v9

    .local v11, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 1753
    .local v12, "$i$f$forEach":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1e
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_34

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v15, v14

    .local v15, "element$iv$iv":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 1752
    .local v16, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v17, v2

    .end local v2    # "screenActors":Ljava/util/Map;
    .local v17, "screenActors":Ljava/util/Map;
    move-object v2, v15

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;

    .local v2, "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    const/16 v22, 0x0

    .line 332
    .local v22, "$i$a$-mapNotNull-MinishCapActorSpriteReader$readFrame$scenery$1":I
    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v26

    if-eqz v26, :cond_31

    move-object/from16 v34, v1

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object/from16 v0, v38

    move/from16 v4, v40

    goto :goto_20

    .line 333
    :cond_31
    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object/from16 v3, v30

    move/from16 v4, v40

    .end local v30    # "palettes":[B
    .end local v40    # "oneDimensional":Z
    .local v3, "palettes":[B
    .local v4, "oneDimensional":Z
    .local v26, "ownerByEntry":Ljava/util/Map;
    .local v27, "entries":Ljava/util/List;
    invoke-direct {v0, v2, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->decodeOam(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;[BZ[B)Landroid/graphics/Bitmap;

    move-result-object v28

    if-eqz v28, :cond_32

    move-object/from16 v29, v28

    .local v29, "bitmap":Landroid/graphics/Bitmap;
    const/16 v28, 0x0

    .line 334
    .local v28, "$i$a$-let-MinishCapActorSpriteReader$readFrame$scenery$1$1":I
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getX()I

    move-result v30

    add-int v30, v30, p2

    move-object/from16 v34, v1

    .end local v1    # "vram":[B
    .local v34, "vram":[B
    sub-int v1, v30, p4

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;->getY()I

    move-result v30

    add-int v30, v30, p3

    move-object/from16 v39, v2

    .end local v2    # "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    .local v39, "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    sub-int v2, v30, p5

    move-object/from16 v30, v3

    move-object/from16 v3, v29

    .end local v29    # "bitmap":Landroid/graphics/Bitmap;
    .local v3, "bitmap":Landroid/graphics/Bitmap;
    .restart local v30    # "palettes":[B
    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;-><init>(IILandroid/graphics/Bitmap;)V

    .line 333
    .end local v3    # "bitmap":Landroid/graphics/Bitmap;
    .end local v28    # "$i$a$-let-MinishCapActorSpriteReader$readFrame$scenery$1$1":I
    goto :goto_1f

    .end local v30    # "palettes":[B
    .end local v34    # "vram":[B
    .end local v39    # "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    .restart local v1    # "vram":[B
    .restart local v2    # "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    .local v3, "palettes":[B
    :cond_32
    move-object/from16 v34, v1

    move-object/from16 v39, v2

    move-object/from16 v30, v3

    .end local v1    # "vram":[B
    .end local v2    # "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    .end local v3    # "palettes":[B
    .restart local v30    # "palettes":[B
    .restart local v34    # "vram":[B
    .restart local v39    # "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    move-object/from16 v0, v38

    .line 335
    :goto_1f
    nop

    .line 1752
    .end local v22    # "$i$a$-mapNotNull-MinishCapActorSpriteReader$readFrame$scenery$1":I
    .end local v39    # "entry":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;
    :goto_20
    if-eqz v0, :cond_33

    .line 1754
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 1752
    .local v1, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v8, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1753
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v1    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v15    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_33
    move-object/from16 v0, p0

    move/from16 v40, v4

    move-object/from16 v2, v17

    move-object/from16 v3, v26

    move-object/from16 v4, v27

    move-object/from16 v1, v34

    .end local v14    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_1e

    .line 1755
    .end local v17    # "screenActors":Ljava/util/Map;
    .end local v26    # "ownerByEntry":Ljava/util/Map;
    .end local v27    # "entries":Ljava/util/List;
    .end local v34    # "vram":[B
    .local v1, "vram":[B
    .local v2, "screenActors":Ljava/util/Map;
    .local v3, "ownerByEntry":Ljava/util/Map;
    .local v4, "entries":Ljava/util/List;
    .restart local v40    # "oneDimensional":Z
    :cond_34
    move-object/from16 v34, v1

    .line 1756
    .end local v1    # "vram":[B
    .end local v11    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$forEach":I
    .restart local v34    # "vram":[B
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapNotNullTo":I
    move-object v0, v8

    check-cast v0, Ljava/util/List;

    .line 1744
    nop

    .line 331
    .end local v6    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapNotNull":I
    nop

    .line 337
    .local v0, "scenery":Ljava/util/List;
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;

    invoke-direct {v1, v5, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;-><init>(Ljava/util/Map;Ljava/util/List;)V

    return-object v1
.end method

.method public final readLivePieces(Ljava/util/List;IIII)Ljava/util/List;
    .locals 10
    .param p1, "actors"    # Ljava/util/List;
    .param p2, "scrollX"    # I
    .param p3, "scrollY"    # I
    .param p4, "originX"    # I
    .param p5, "originY"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;IIII)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;",
            ">;"
        }
    .end annotation

    const-string v0, "actors"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 347
    const/16 v8, 0x20

    const/4 v9, 0x0

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-static/range {v1 .. v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->readFrame$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;Ljava/util/List;IIIILjava/util/Map;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;->getScenery()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final snapshotRequests()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 208
    const/4 v0, 0x7

    new-array v0, v0, [Lkotlin/Pair;

    const-wide/32 v1, 0x7000000

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/16 v2, 0x400

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 209
    const-wide/32 v1, 0x5000200

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/16 v2, 0x200

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 208
    nop

    .line 210
    const-wide/32 v3, 0x4000000

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v0, v3

    .line 208
    nop

    .line 211
    const-wide/32 v3, 0x6010000

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/16 v3, 0x4000

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v4, 0x3

    aput-object v1, v0, v4

    .line 208
    nop

    .line 212
    const-wide/32 v4, 0x6014000

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v3, 0x4

    aput-object v1, v0, v3

    .line 208
    nop

    .line 213
    const-wide/32 v3, 0x20000c0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/16 v3, 0xc00

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v3, 0x5

    aput-object v1, v0, v3

    .line 208
    nop

    .line 214
    const-wide/32 v3, 0x3000012

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 208
    nop

    .line 207
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 215
    return-object v0
.end method
