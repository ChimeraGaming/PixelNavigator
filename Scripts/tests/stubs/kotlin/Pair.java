package kotlin;

/** Pair adapter for JVM fixture tests without the Android runtime. */
public final class Pair<A,B> {
    private final A first;
    private final B second;
    public Pair(A first,B second){this.first=first;this.second=second;}
    public A getFirst(){return first;}
    public B getSecond(){return second;}
}
