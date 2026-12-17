package com.chimeragaming.pixelnavigator.ui;

import java.io.IOException;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.net.SocketTimeoutException;
import java.nio.charset.StandardCharsets;
import java.util.function.BooleanSupplier;
import java.util.regex.Pattern;

/** Setup probes with an optional exit command for a verified contentless session on a dedicated port. */
public final class RetroArchSetupConnection {
    private static final int TRACKING_PORT = 55355;
    private static final String CONTENTLESS_STATUS = "GET_STATUS CONTENTLESS";
    // Upstream returns PACKAGE_VERSION alone. Retain support for the prefixed reply too.
    private static final Pattern VERSION_REPLY = Pattern.compile(
            "(?:VERSION[ \\t]+)?[0-9]{1,9}\\.[0-9]{1,9}(?:\\.[0-9]{1,9})?(?:[_+-][A-Za-z0-9._+-]{1,40})?");
    private final InetAddress host;
    private final int port;
    public RetroArchSetupConnection() throws IOException { this(InetAddress.getByName("127.0.0.1"), TRACKING_PORT); }
    public RetroArchSetupConnection(InetAddress host, int port) { this.host = host; this.port = port; }

    /** Finds a free IPv4 loopback port, releasing it for the verification process to bind. */
    static int availableVerificationPort() throws IOException {
        InetAddress loopback = InetAddress.getByName("127.0.0.1");
        try (DatagramSocket socket = new DatagramSocket(0, loopback)) {
            if (socket.getLocalPort() != TRACKING_PORT) return socket.getLocalPort();
            try (DatagramSocket alternative = new DatagramSocket(0, loopback)) {
                return alternative.getLocalPort();
            }
        }
    }
    public String request(String command, String prefix, int timeout, BooleanSupplier cancelled) throws IOException {
        return request(command, prefix, timeout, cancelled, new RejectedReplies());
    }

    private static final class RejectedReplies {
        int format;
        int endpoint;
    }

    private String request(String command, String prefix, int timeout, BooleanSupplier cancelled,
            RejectedReplies rejected) throws IOException {
        if (cancelled.getAsBoolean()) return null;
        try (DatagramSocket socket = new DatagramSocket()) {
            return request(socket, command, prefix, timeout, cancelled, rejected);
        }
    }

    private void send(DatagramSocket socket, String command) throws IOException {
        byte[] data = command.getBytes(StandardCharsets.US_ASCII);
        socket.send(new DatagramPacket(data, data.length, host, port));
    }

    private String request(DatagramSocket socket, String command, String prefix, int timeout,
            BooleanSupplier cancelled, RejectedReplies rejected) throws IOException {
        if (cancelled.getAsBoolean()) return null;
        send(socket, command);
        long deadline = System.nanoTime() + timeout * 1000000L;
        while (!cancelled.getAsBoolean()) {
            long left = (deadline - System.nanoTime()) / 1000000L;
            if (left <= 0) return null;
            socket.setSoTimeout((int)Math.max(1, Math.min(left, 100)));
            byte[] buffer = new byte[4096];
            DatagramPacket reply = new DatagramPacket(buffer, buffer.length);
            try { socket.receive(reply); } catch (SocketTimeoutException wait) { continue; }
            if (!reply.getAddress().equals(host) || reply.getPort() != port) {
                rejected.endpoint++;
                continue;
            }
            String text = new String(reply.getData(), reply.getOffset(), reply.getLength(), StandardCharsets.US_ASCII).trim();
            boolean matches = "VERSION".equals(command)
                    ? VERSION_REPLY.matcher(text).matches()
                    : text.equals(prefix) || text.startsWith(prefix + " ");
            if (matches) return text;
            rejected.format++;
        }
        return null;
    }

    /** Rechecks the exact version and contentless status before sending one exit command. */
    boolean quitVerifiedContentless(String installedVersion, BooleanSupplier cancelled) throws IOException {
        if (!host.isLoopbackAddress() || port <= 0 || port == TRACKING_PORT || cancelled.getAsBoolean()) return false;
        try (DatagramSocket socket = new DatagramSocket()) {
            RejectedReplies rejected = new RejectedReplies();
            String version = request(socket, "VERSION", "VERSION", 240, cancelled, rejected);
            if (version == null || !RetroArchSetupPolicy.supportedVersion(version)
                    || !RetroArchSetupPolicy.sameVersion(installedVersion, version)) return false;
            String status = request(socket, "GET_STATUS", "GET_STATUS", 240, cancelled, rejected);
            if (!CONTENTLESS_STATUS.equals(status) || cancelled.getAsBoolean()) return false;
            send(socket, "QUIT");
            return true;
        }
    }
    public boolean alreadyRunning(BooleanSupplier cancelled) throws IOException {
        RejectedReplies rejected = new RejectedReplies();
        if (request("VERSION", "VERSION", 180, cancelled, rejected) != null) {
            DebugLog.record("setup prelaunch=version_replied");
            return true;
        }
        if (!cancelled.getAsBoolean() && request("GET_STATUS", "GET_STATUS", 180, cancelled, rejected) != null) {
            DebugLog.record("setup prelaunch=status_replied");
            return true;
        }
        if (DebugLog.isLive()) {
            DebugLog.record("setup prelaunch=" + (cancelled.getAsBoolean() ? "cancelled"
                    : rejected.format > 0 ? "reply_rejected" : "no_reply")
                    + " rejected_format_packets=" + rejected.format + " wrong_endpoint_packets=" + rejected.endpoint);
        }
        return false;
    }

    private enum MemoryReply { NONE, NO_CORE, BYTE, INVALID }

    private static MemoryReply memoryReply(String text) {
        if (text == null) return MemoryReply.NONE;
        String[] fields = text.split("\\s+");
        if (fields.length < 3 || !fields[1].matches("(?:0[xX])?0+")) return MemoryReply.INVALID;
        if (fields[2].equals("-1")) return MemoryReply.NO_CORE;
        return fields[2].matches("[0-9a-fA-F]{2}") ? MemoryReply.BYTE : MemoryReply.INVALID;
    }

    private static String statusReply(String status) {
        if (status.equals(CONTENTLESS_STATUS)) return "contentless";
        if (status.equals("GET_STATUS ERROR")) return "error";
        if (status.startsWith("GET_STATUS PLAYING") || status.startsWith("GET_STATUS PAUSED")) return "content_loaded";
        return "replied";
    }

    public String verify(String installedVersion, BooleanSupplier cancelled) throws IOException {
        return verifySession(installedVersion, cancelled).error;
    }

    static final class Verification {
        final String error;
        final boolean contentless;

        private Verification(String error, boolean contentless) {
            this.error = error;
            this.contentless = contentless;
        }

        private static Verification failed(String error) { return new Verification(error, false); }
    }

    /** Verifies the connection and reports whether the matched session has no content loaded. */
    Verification verifySession(String installedVersion, BooleanSupplier cancelled) throws IOException {
        long started = System.nanoTime();
        long deadline = started + 6000000000L;
        String result = "probe_error";
        String versionResult = "no_reply";
        String statusResult = "not_sent";
        MemoryReply memoryResult = null;
        int attempts = 0;
        int firstVersionReply = 0;
        int firstStatusReply = 0;
        int firstMemoryReply = 0;
        String lastProbe = "none";
        String versionFormat = "none";
        RejectedReplies versionRejected = new RejectedReplies();
        RejectedReplies statusRejected = new RejectedReplies();
        RejectedReplies memoryRejected = new RejectedReplies();
        try {
            while (!cancelled.getAsBoolean() && System.nanoTime() < deadline) {
                attempts++;
                lastProbe = "version";
                String version = request("VERSION", "VERSION", 240, cancelled, versionRejected);
                if (version != null) {
                    if (firstVersionReply == 0) firstVersionReply = attempts;
                    versionFormat = version.startsWith("VERSION") ? "prefixed" : "bare";
                    if (!RetroArchSetupPolicy.supportedVersion(version)) {
                        versionResult = "unsupported";
                        result = "version_rejected";
                        return Verification.failed("This RetroArch does not meet the required Nightly version. Nightly 1.22.2 or newer is required.");
                    }
                    if (!RetroArchSetupPolicy.sameVersion(installedVersion, version)) {
                        versionResult = "mismatch";
                        result = "version_rejected";
                        return Verification.failed("A different RetroArch version answered. Quit all RetroArch sessions, then retry the selected Nightly.");
                    }
                    versionResult = "matched";
                    lastProbe = "status";
                    String status = request("GET_STATUS", "GET_STATUS", 240, cancelled, statusRejected);
                    if (status != null) {
                        if (firstStatusReply == 0) firstStatusReply = attempts;
                        statusResult = statusReply(status);
                    } else if (statusResult.equals("not_sent")) statusResult = "no_reply";
                    lastProbe = "memory";
                    MemoryReply memory = memoryReply(request("READ_CORE_MEMORY 0 1", "READ_CORE_MEMORY", 240,
                            cancelled, memoryRejected));
                    if (firstMemoryReply == 0 && memory != MemoryReply.NONE) firstMemoryReply = attempts;
                    if (memory != MemoryReply.NONE || memoryResult == null) memoryResult = memory;
                    // A -1 memory reply is expected without a core. It still proves the command is recognized.
                    if (status != null && (memory == MemoryReply.NO_CORE || memory == MemoryReply.BYTE)) {
                        result = "passed";
                        return new Verification(null, CONTENTLESS_STATUS.equals(status));
                    }
                }
                if (!cancelled.getAsBoolean()) {
                    try { Thread.sleep(60); } catch (InterruptedException stop) {
                        Thread.currentThread().interrupt();
                        result = "cancelled";
                        return Verification.failed("Setup was closed.");
                    }
                }
            }
            if (cancelled.getAsBoolean()) {
                result = "cancelled";
                return Verification.failed("Setup was closed.");
            }
            result = "timed_out";
            return Verification.failed("The selected RetroArch did not answer the required tracking commands. Use Quit RetroArch, then retry so it can load the saved profile. If it still fails, choose another Nightly or download Nightly.");
        } finally {
            if (DebugLog.isLive()) {
                String memorySummary = memoryResult == null ? "not_sent"
                        : memoryResult.name().toLowerCase(java.util.Locale.ROOT);
                if (firstVersionReply == 0 && versionRejected.format > 0) versionResult = "reply_rejected";
                if ("no_reply".equals(statusResult) && statusRejected.format > 0) statusResult = "reply_rejected";
                if (memoryResult == MemoryReply.NONE && memoryRejected.format > 0) memorySummary = "reply_rejected";
                DebugLog.record("setup connection=" + result + " version=" + versionResult + " status=" + statusResult
                        + " memory=" + memorySummary + " attempts=" + attempts + " last_probe=" + lastProbe
                        + " version_format=" + versionFormat
                        + " rejected_format_packets_version=" + versionRejected.format
                        + " rejected_format_packets_status=" + statusRejected.format
                        + " rejected_format_packets_memory=" + memoryRejected.format
                        + " wrong_endpoint_packets=" + (versionRejected.endpoint + statusRejected.endpoint + memoryRejected.endpoint)
                        + " first_reply_round_version=" + firstVersionReply
                        + " first_reply_round_status=" + firstStatusReply
                        + " first_reply_round_memory=" + firstMemoryReply
                        + " elapsed_ms=" + ((System.nanoTime() - started) / 1000000));
            }
        }
    }
}
