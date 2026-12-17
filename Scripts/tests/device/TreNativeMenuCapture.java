import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.charset.StandardCharsets;

/** Read-only GBA display-memory capture for the TRE menu art audit. */
public final class TreNativeMenuCapture {
    public static void main(String[] args) throws Exception {
        if (args.length != 1) throw new IllegalArgumentException("Output directory required");
        Files.createDirectories(Paths.get(args[0]));
        long[] bases = {0x04000000L, 0x05000000L, 0x06000000L, 0x07000000L};
        int[] sizes = {0x60, 0x400, 0x18000, 0x400};
        String[] names = {"io", "pal", "vram", "oam"};
        try (DatagramSocket socket = new DatagramSocket()) {
            socket.setSoTimeout(3000);
            for (int i = 0; i < bases.length; i++) {
                byte[] output = new byte[sizes[i]];
                for (int offset = 0; offset < output.length; offset += 256) {
                    int size = Math.min(256, output.length - offset);
                    long address = bases[i] + offset;
                    byte[] command = ("READ_CORE_MEMORY " + Long.toHexString(address) + " " + size + "\n")
                            .getBytes(StandardCharsets.UTF_8);
                    socket.send(new DatagramPacket(command, command.length,
                            InetAddress.getByName("127.0.0.1"), 55355));
                    byte[] response = new byte[4096];
                    DatagramPacket packet = new DatagramPacket(response, response.length);
                    socket.receive(packet);
                    String[] fields = new String(response, 0, packet.getLength(), StandardCharsets.UTF_8)
                            .trim().split("\\s+");
                    if (fields.length != size + 2 || !"READ_CORE_MEMORY".equals(fields[0]) ||
                            Long.parseLong(fields[1], 16) != address)
                        throw new IllegalStateException("Incomplete " + names[i] + " page");
                    for (int index = 0; index < size; index++)
                        output[offset + index] = (byte) Integer.parseInt(fields[index + 2], 16);
                }
                Files.write(Paths.get(args[0], "0-" + names[i] + ".bin"), output);
                System.out.println("Captured " + names[i] + " " + output.length);
            }
        }
    }
}
