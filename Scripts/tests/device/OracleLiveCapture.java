import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;

/** Read-only Oracle of Ages memory snapshot for map and actor research. */
public final class OracleLiveCapture {
    private static byte[] read(DatagramSocket socket, long address, int length) throws Exception {
        String command = "READ_CORE_MEMORY " + Long.toHexString(address) + " " + length + "\n";
        byte[] bytes = command.getBytes(StandardCharsets.US_ASCII);
        socket.send(new DatagramPacket(bytes, bytes.length, InetAddress.getByName("127.0.0.1"), 55355));
        byte[] reply = new byte[4096];
        DatagramPacket packet = new DatagramPacket(reply, reply.length);
        socket.receive(packet);
        String[] fields = new String(reply, 0, packet.getLength(), StandardCharsets.US_ASCII).trim().split("\\s+");
        if (fields.length != length + 2 || !fields[0].equals("READ_CORE_MEMORY") ||
                Long.parseLong(fields[1], 16) != address)
            throw new IllegalStateException("Invalid read at " + Long.toHexString(address));
        byte[] result = new byte[length];
        for (int i = 0; i < length; i++) result[i] = (byte)Integer.parseInt(fields[i + 2], 16);
        return result;
    }

    private static void capture(DatagramSocket socket, String directory, String name,
                                long address, int length) throws Exception {
        byte[] result = new byte[length];
        for (int offset = 0; offset < length; offset += 256) {
            int count = Math.min(256, length - offset);
            byte[] part = read(socket, address + offset, count);
            System.arraycopy(part, 0, result, offset, count);
        }
        Files.write(Paths.get(directory, name), result);
        System.out.println(name + " " + result.length + " bytes");
    }

    public static void main(String[] args) throws Exception {
        if (args.length != 1) throw new IllegalArgumentException("Capture directory required");
        Files.createDirectories(Paths.get(args[0]));
        try (DatagramSocket socket = new DatagramSocket()) {
            socket.setSoTimeout(3000);
            capture(socket, args[0], "header.bin", 0x100, 0x50);
            capture(socket, args[0], "vram.bin", 0x8000, 0x2000);
            capture(socket, args[0], "wram.bin", 0xc000, 0x2000);
            capture(socket, args[0], "oam.bin", 0xfe00, 0xa0);
            capture(socket, args[0], "high.bin", 0xff00, 0x80);
            for (long address : new long[]{0x10000, 0x10f00, 0x10f40, 0x11000}) {
                try {
                    capture(socket, args[0], "extended_" + Long.toHexString(address) + ".bin", address, 0x40);
                } catch (Exception unavailable) {
                    System.out.println("Extended memory unavailable at " + Long.toHexString(address));
                }
            }
        }
    }
}
