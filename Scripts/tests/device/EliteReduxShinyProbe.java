import java.lang.reflect.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;

public final class EliteReduxShinyProbe {
 static void check(boolean value, String message) { if (!value) throw new AssertionError(message); }

 static final class Replay implements AutoCloseable {
  final DatagramSocket socket;
  final Thread thread;
  byte[] pokemon;
  int count = 1;
  int writes;
  volatile Exception failure;

  Replay(byte[] fixture) throws Exception {
   pokemon = fixture.clone();
   socket = new DatagramSocket(0, InetAddress.getByName("127.0.0.1"));
   thread = new Thread(() -> {
    while (!socket.isClosed()) try {
     DatagramPacket packet = new DatagramPacket(new byte[4096], 4096);
     socket.receive(packet);
     String[] fields = new String(packet.getData(), 0, packet.getLength(), "US-ASCII").trim().split("\\s+");
     long address = Long.parseLong(fields[1], 16);
     StringBuilder reply = new StringBuilder(fields[0] + " " + fields[1]);
     if (fields[0].equals("READ_CORE_MEMORY")) {
      int length = Integer.parseInt(fields[2]);
      byte[] data;
      if (address == 0x0202ABD8L) {
       check(length == 1, "Unexpected party-count read");
       data = new byte[]{(byte) count};
      } else {
       check(address == 0x0202ABDCL && length == 76, "Unexpected party read");
       data = pokemon;
      }
      for (byte value : data) reply.append(String.format(" %02X", value & 255));
     } else {
      check(fields[0].equals("WRITE_CORE_MEMORY"), "Unexpected command");
      check(address == 0x0202ABF3L && fields.length == 3, "Write must target only shiny byte");
      pokemon[0x17] = (byte) Integer.parseInt(fields[2], 16);
      writes++;
      reply.append(" 1");
     }
     byte[] bytes = reply.toString().getBytes("US-ASCII");
     socket.send(new DatagramPacket(bytes, bytes.length, packet.getAddress(), packet.getPort()));
    } catch (Exception exception) { if (!socket.isClosed()) failure = exception; }
   }, "elite-redux-shiny-replay");
   thread.start();
  }

  public void close() throws Exception {
   socket.close();
   thread.join(1000);
   if (failure != null) throw failure;
  }
 }

 public static void main(String[] args) throws Exception {
  byte[] ram = Files.readAllBytes(Paths.get(args[0]));
  byte[] original = Arrays.copyOfRange(ram, 0x2ABDC, 0x2ABDC + 76);
  check((ram[0x2ABD8] & 255) == 1 && (original[0x10] & 255) == 7 &&
    (original[0x3C] & 255) == 5, "Captured Squirtle fixture differs");
  Class<?> clientType = Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");
  Class<?> spaceType = Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace");
  Class<?> enforcerType = Class.forName("com.chimeragaming.pixelnavigator.games.generic.CompressedExpansionShinyStarterEnforcer");
  try (Replay replay = new Replay(original)) {
   Object client = clientType.getConstructor(int.class, spaceType)
     .newInstance(replay.socket.getLocalPort(), spaceType.getField("SYSTEM_MEMORY").get(null));
   Object enforcer = enforcerType.getConstructor(clientType, long.class, long.class, int.class, Set.class, Integer.class)
     .newInstance(client, 0x0202ABD8L, 0x0202ABDCL, 76, null, 15);
   Method poll = enforcerType.getMethod("poll", boolean.class);
   poll.invoke(enforcer, false);
   check(replay.writes == 0, "Disabled setting wrote memory");
   poll.invoke(enforcer, true);
   check(replay.writes == 1, "Starter was not made shiny");
   check((replay.pokemon[0x17] & 0x3c) == 0x14, "Shiny and maximum-shiny flags differ");
   for (int i = 0; i < 76; i++) if (i != 0x17) check(original[i] == replay.pokemon[i], "Other byte changed at " + i);
   poll.invoke(enforcer, true);
   check(replay.writes == 1, "Shiny starter rewritten");
   replay.pokemon = original.clone();
   replay.count = 2;
   poll.invoke(enforcer, true);
   check(replay.writes == 1, "Multiple-party guard failed");
   replay.count = 1;
   replay.pokemon[0x3C] = 16;
   poll.invoke(enforcer, true);
   check(replay.writes == 1, "Level guard failed");
   replay.pokemon = original.clone();
   replay.pokemon[0x10] = 0;
   poll.invoke(enforcer, true);
   check(replay.writes == 1, "Species guard failed");
   clientType.getMethod("close").invoke(client);
  }
  System.out.println("PASS: Elite Redux starter shiny flags and one-byte write guards");
 }
}
