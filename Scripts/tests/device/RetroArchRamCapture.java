import java.net.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;

/** Read-only GBA work RAM capture for local tracker audits. */
public final class RetroArchRamCapture {
    public static void main(String[] args) throws Exception {
        if (args.length != 3) throw new IllegalArgumentException("output file, base and size required");
        long base = Long.parseLong(args[1], 16);
        int size = Integer.parseInt(args[2], 16);
        if (!((base == 0x02000000L && size == 0x40000) ||
                (base == 0x03000000L && size == 0x8000) ||
                (base == 0x0e000000L && size == 0x20000)))
            throw new IllegalArgumentException("unsupported RAM region");
        byte[] ram = new byte[size];
        try (DatagramSocket socket = new DatagramSocket()) {
            socket.setSoTimeout(3000);
            for (int offset = 0; offset < ram.length; offset += 512) {
                long address = base + offset;
                String command = "READ_CORE_MEMORY " + Long.toHexString(address) + " 512\n";
                byte[] request = command.getBytes(StandardCharsets.UTF_8);
                socket.send(new DatagramPacket(request, request.length, InetAddress.getByName("127.0.0.1"), 55355));
                byte[] reply = new byte[4096];
                DatagramPacket packet = new DatagramPacket(reply, reply.length);
                socket.receive(packet);
                String[] fields = new String(reply, 0, packet.getLength(), StandardCharsets.UTF_8).trim().split("\\s+");
                if (fields.length != 514 || !fields[0].equals("READ_CORE_MEMORY") ||
                        Long.parseLong(fields[1], 16) != address)
                    throw new IllegalStateException("bad read at " + Long.toHexString(address));
                for (int i = 0; i < 512; i++) ram[offset + i] = (byte)Integer.parseInt(fields[i + 2], 16);
            }
        }
        Files.write(Paths.get(args[0]), ram);
        System.out.println("Captured " + ram.length + " bytes");
    }
}
