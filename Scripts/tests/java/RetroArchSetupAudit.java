import com.chimeragaming.pixelnavigator.ui.RetroArchSetupPolicy;
import com.chimeragaming.pixelnavigator.ui.RetroArchSetupConnection;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.util.concurrent.atomic.AtomicBoolean;

public final class RetroArchSetupAudit {
    static int checks;
    static void check(boolean value, String description) { checks++; if (!value) throw new AssertionError(description); }
    static final class Server implements AutoCloseable {
        final DatagramSocket socket = new DatagramSocket(0, InetAddress.getLoopbackAddress());
        final List<String> commands = Collections.synchronizedList(new ArrayList<>());
        volatile boolean running = true;
        final Thread thread;
        Server(String versionReply, String memory, boolean status) throws Exception {
            socket.setSoTimeout(100);
            thread = new Thread(() -> {
                while (running) {
                    try {
                        byte[] buffer = new byte[4096]; DatagramPacket packet = new DatagramPacket(buffer, buffer.length);
                        socket.receive(packet); String command = new String(packet.getData(), 0, packet.getLength(), StandardCharsets.US_ASCII).trim(); commands.add(command);
                        String reply = command.equals("VERSION") ? versionReply : command.equals("GET_STATUS") && status ? "GET_STATUS CONTENTLESS" : command.startsWith("READ_CORE_MEMORY") ? memory : null;
                        if (reply != null) { byte[] data = reply.getBytes(StandardCharsets.US_ASCII); socket.send(new DatagramPacket(data, data.length, packet.getAddress(), packet.getPort())); }
                    } catch (SocketTimeoutException wait) { } catch (Exception error) { if (running) throw new RuntimeException(error); }
                }
            }); thread.setDaemon(true); thread.start();
        }
        RetroArchSetupConnection client() { return new RetroArchSetupConnection(InetAddress.getLoopbackAddress(), socket.getLocalPort()); }
        public void close() throws Exception { running = false; socket.close(); thread.join(500); }
    }
    public static void main(String[] args) throws Exception {
        for (String value : new String[]{"1.22.2_GIT", "1.22.2", "VERSION 1.22.2", "1.22.3", "1.23.0", "2.0.0", "v1.22.10"}) check(RetroArchSetupPolicy.supportedVersion(value), "minimum version: " + value);
        for (String value : new String[]{null, "", "RetroArch", "Unknown version", "1.22.1_GIT", "1.22", "1.19.1", "0.99.100"}) check(!RetroArchSetupPolicy.supportedVersion(value), "missing or older version: " + value);
        check(RetroArchSetupPolicy.sameVersion("1.22.2_GIT", "VERSION 1.22.2"), "native version may omit GIT suffix");
        check(!RetroArchSetupPolicy.sameVersion("1.22.3_GIT", "VERSION 1.22.2"), "reject a different installed version");
        long cutoff = RetroArchSetupPolicy.MIN_BUILD_TIMESTAMP;
        long thorBuild = 1788775436L;
        long now = 1794355200L;
        check("2026-06-01".equals(RetroArchSetupPolicy.buildDate(cutoff)), "cutoff date uses UTC");
        check(RetroArchSetupPolicy.buildTimestamp("1.22.2_GIT", thorBuild, now) == thorBuild, "decode installed Nightly build code");
        check("2026-09-07".equals(RetroArchSetupPolicy.buildDate(thorBuild)), "Thor build date");
        check(RetroArchSetupPolicy.buildTimestamp("1.22.2 (2026-06-01)", 252, now) == cutoff, "read explicit build date");
        check(RetroArchSetupPolicy.buildTimestamp("1.22.2 (2026-02-30)", 252, now) == 0, "ignore invalid date");
        check(RetroArchSetupPolicy.buildTimestamp("1.22.2_GIT", 252, now) == 0, "small codes do not imply a date");
        check(RetroArchSetupPolicy.buildTimestamp("1.22.2_GIT", 20260601L, now) == 0, "reject non-timestamp codes");
        check(RetroArchSetupPolicy.buildTimestamp("1.22.2_GIT", now + 172800, now) == 0, "reject implausible future codes");
        check(!RetroArchSetupPolicy.eligibleBuild("1.22.2_GIT", cutoff - 1), "reject dated builds before June 1");
        check(RetroArchSetupPolicy.eligibleBuild("1.22.2_GIT", cutoff), "accept June 1 inclusive");
        check(!RetroArchSetupPolicy.eligibleBuild("1.22.1_GIT", thorBuild), "recent date cannot override minimum version");
        check(RetroArchSetupPolicy.eligibleBuild("1.22.2_GIT", 0), "undated builds can be verified manually");
        int count = 0, prompted = 0; String prior = "";
        for (int i = 1; i <= 7; i++) {
            RetroArchSetupPolicy.Failure f = RetroArchSetupPolicy.fail(count, prompted, prior, "verify-" + i, false);
            check(f.count == i, "one increment per complete attempt"); check(f.prompt == (i == 3 || i == 6), "third failure recovery, without a prompt on every tap");
            RetroArchSetupPolicy.Failure duplicate = RetroArchSetupPolicy.fail(f.count, f.promptedAt, f.attempt, f.attempt, false);
            check(duplicate.count == f.count && !duplicate.prompt, "duplicate callback ignored");
            RetroArchSetupPolicy.Failure cancel = RetroArchSetupPolicy.fail(f.count, f.promptedAt, f.attempt, "cancelled-" + i, true);
            check(cancel.count == f.count && !cancel.prompt, "cancelled picker ignored");
            count = f.count; prompted = f.promptedAt; prior = f.attempt;
        }
        check(RetroArchSetupPolicy.fail(0, 0, "", "new-target", false).count == 1, "new target has its own attempts");
        try (Server server = new Server("1.22.2\n", "READ_CORE_MEMORY 0 -1 no memory map defined\n", true)) {
            check(server.client().alreadyRunning(() -> false), "detect an existing listener from the bare VERSION reply");
            check(server.commands.equals(Collections.singletonList("VERSION")), "VERSION identifies a running listener before GET_STATUS fallback");
            check(server.client().verify("1.22.2_GIT", () -> false) == null, "contentless recognized memory command passes setup");
            check(server.commands.subList(1, server.commands.size()).equals(Arrays.asList("VERSION", "GET_STATUS", "READ_CORE_MEMORY 0 1")),
                    "bare VERSION still requires both subsequent probes in order");
            check(server.commands.contains("READ_CORE_MEMORY 0 1"), "verify tracking command rather than version alone");
            check(!server.commands.contains("QUIT"), "never quit an unidentified session");
            int sent = server.commands.size();
            check(server.client().request("VERSION", "VERSION", 200, () -> true) == null, "cancelled request returns");
            Thread.sleep(130); check(sent == server.commands.size(), "close prevents queued commands");
        }
        try (Server server = new Server("VERSION 1.22.2\r\n", "READ_CORE_MEMORY 0 AB\n", true)) {
            check(server.client().verify("1.22.2_GIT", () -> false) == null,
                    "the prefixed compatibility reply and a single memory byte still pass");
        }
        try (Server server = new Server("1.22.2_GIT\n", "READ_CORE_MEMORY 0 -1\n", true)) {
            check(server.client().verify("1.22.2", () -> false) == null,
                    "the bare Nightly suffix preserves numeric version matching");
        }
        try (Server server = new Server("1.19.1\n", "READ_CORE_MEMORY 0 -1", true)) {
            check(server.client().verify("1.19.1", () -> false).contains("required Nightly"), "ordinary older installation cannot pass");
        }
        try (Server server = new Server("1.22.2\n", "READ_CORE_MEMORY 0 -1", true)) {
            check(server.client().verify("1.23.0_GIT", () -> false).contains("different RetroArch"), "wrong endpoint version rejected");
            check(server.commands.equals(Collections.singletonList("VERSION")), "version mismatch stops before status and memory probes");
        }
        for (String invalid : new String[]{"GET_STATUS 1.22.2\n", "arbitrary 1.22.2 text\n", "VERSION nonsense 1.22.2\n", "1.22.2\nGET_STATUS CONTENTLESS"}) {
            try (Server server = new Server(invalid, "READ_CORE_MEMORY 0 -1", true)) {
                check(server.client().request("VERSION", "VERSION", 200, () -> false) == null,
                        "reject malformed or unrelated version-shaped reply: " + invalid.trim());
            }
        }
        try (Server server = new Server(null, "READ_CORE_MEMORY 0 -1", true)) {
            check(server.client().alreadyRunning(() -> false), "GET_STATUS still detects a listener without a VERSION reply");
            check(server.commands.equals(Arrays.asList("VERSION", "GET_STATUS")), "GET_STATUS remains a fallback after no version reply");
        }
        try (Server server = new Server("1.22.2\n", "READ_CORE_MEMORY broken reply", true)) {
            long start = System.nanoTime(); AtomicBoolean stop = new AtomicBoolean();
            Thread cancel = new Thread(() -> { try { Thread.sleep(300); } catch (Exception ignored) { } stop.set(true); }); cancel.start();
            check(server.client().verify("1.22.2_GIT", stop::get).contains("closed"), "malformed memory data cannot pass");
            check((System.nanoTime() - start) / 1000000L < 1000, "close interrupts verification promptly"); cancel.join();
        }
        try (Server server = new Server("1.22.2\n", null, true)) {
            check(server.client().verify("1.22.2_GIT", () -> false).contains("required tracking commands"), "VERSION and GET_STATUS alone cannot pass");
        }
        try (Server server = new Server("1.22.2\n", "READ_CORE_MEMORY 0 AB", false)) {
            check(server.client().verify("1.22.2_GIT", () -> false).contains("required tracking commands"), "VERSION and memory alone cannot pass without status");
        }
        System.out.println("{\"passed\":true,\"checks\":" + checks + ",\"scope\":\"version boundaries, loop replay, bare and prefixed UDP replies, required probes and cancellation\"}");
    }
}
