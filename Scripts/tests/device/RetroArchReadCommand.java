import java.net.*;
import java.nio.charset.StandardCharsets;

/** Read-only RAM probe for local emulator audits. */
public final class RetroArchReadCommand {
    public static void main(String[] args) throws Exception {
        if (args.length != 2) throw new IllegalArgumentException("address and byte count required");
        long address = Long.parseLong(args[0], 16);
        int length = Integer.parseInt(args[1]);
        boolean ewram = address >= 0x02000000 && address + length <= 0x02040000;
        boolean iwram = address >= 0x03000000 && address + length <= 0x03008000;
        boolean palette = address >= 0x05000000 && address + length <= 0x05000400;
        boolean save = address >= 0x0e000000 && address + length <= 0x0e020000;
        if ((!ewram && !iwram && !palette && !save) || length < 1 || length > 512)
            throw new IllegalArgumentException("outside GBA work RAM");
        String command = "READ_CORE_MEMORY " + Long.toHexString(address) + " " + length + "\n";
        try (DatagramSocket socket = new DatagramSocket()) {
            socket.setSoTimeout(3000);
            byte[] bytes = command.getBytes(StandardCharsets.UTF_8);
            socket.send(new DatagramPacket(bytes, bytes.length, InetAddress.getByName("127.0.0.1"), 55355));
            byte[] reply = new byte[4096];
            DatagramPacket packet = new DatagramPacket(reply, reply.length);
            socket.receive(packet);
            System.out.println(new String(reply, 0, packet.getLength(), StandardCharsets.UTF_8));
        }
    }
}
