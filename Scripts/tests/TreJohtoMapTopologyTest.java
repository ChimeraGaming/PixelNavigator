import com.chimeragaming.pixelnavigator.ui.TreJohtoMapTopology;

public final class TreJohtoMapTopologyTest {
    private static void equal(int actual, int expected, String label) {
        if (actual != expected) throw new AssertionError(label + ": " + actual + " != " + expected);
    }

    public static void main(String[] args) {
        TreJohtoMapTopology world = new TreJohtoMapTopology();
        world.addMap(0, 0, 30, 20);
        world.addMap(0, 17, 40, 25);
        world.addConnection(0, 0, "east", 10, 0, 17);
        world.addConnection(0, 17, "west", -10, 0, 0);
        world.build();
        TreJohtoMapTopology.Placement east = world.placement(0, 17);
        equal(east.x, 30, "reciprocal east x");
        equal(east.y, 10, "reciprocal east y");
        equal(world.component(0, 0).size(), 2, "reciprocal component");
        equal(world.inconsistentConnectionCount(), 0, "reciprocal conflicts");

        TreJohtoMapTopology oneWay = new TreJohtoMapTopology();
        oneWay.addMap(1, 1, 20, 15);
        oneWay.addMap(1, 2, 18, 25);
        oneWay.addConnection(1, 2, "south", -3, 1, 1);
        oneWay.build();
        equal(oneWay.component(1, 1).size(), 2, "one-way component");
        TreJohtoMapTopology.Placement southern = oneWay.placement(1, 1);
        TreJohtoMapTopology.Placement northern = oneWay.placement(1, 2);
        equal(southern.x - northern.x, -3, "one-way south x");
        equal(southern.y - northern.y, 25, "one-way south y");

        // ROM 56:6 has an east connection to 56:25 without a return link.
        TreJohtoMapTopology oneWayNative = new TreJohtoMapTopology();
        oneWayNative.addMap(56, 6, 60, 55);
        oneWayNative.addMap(56, 25, 36, 28);
        oneWayNative.addConnection(56, 6, "east", 1, 56, 25);
        oneWayNative.build();
        equal(oneWayNative.placement(56, 25).x, 60, "native one-way east x");
        equal(oneWayNative.placement(56, 25).y, 1, "native one-way east y");

        TreJohtoMapTopology indoors = new TreJohtoMapTopology();
        indoors.addMap(34, 58, 12, 12);
        indoors.addMap(34, 24, 16, 16);
        indoors.addWarp(34, 58, 34, 24);
        indoors.build();
        equal(indoors.component(34, 58).size(), 1, "warp is not a seam");
        equal(indoors.component(34, 24).size(), 1, "warp target remains separate");
        if (!indoors.hasWarp(34, 58, 34, 24)) throw new AssertionError("native warp missing");
        System.out.println("TRE topology tests passed");
    }
}
