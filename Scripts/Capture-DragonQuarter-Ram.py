import argparse
import pathlib
import socket


def capture(host, output, start, size):
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    sock.settimeout(2)
    with output.open("wb") as target:
        for address in range(start, start + size, 4096):
            count = min(4096, start + size - address)
            command = f"READ_CORE_RAM {address:x} {count}".encode("ascii")
            for attempt in range(3):
                sock.sendto(command, (host, 55355))
                try:
                    response = sock.recv(65535).split()
                    if len(response) != count + 2 or response[0] != b"READ_CORE_RAM" or int(response[1], 16) != address:
                        raise ValueError(f"Unexpected response at {address:x}")
                    target.write(bytes(int(value, 16) for value in response[2:]))
                    break
                except (socket.timeout, ValueError):
                    if attempt == 2:
                        raise
            if address > start and (address - start) % (4 * 1024 * 1024) == 0:
                print(f"{(address - start) // (1024 * 1024)} MiB", flush=True)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("host")
    parser.add_argument("output", type=pathlib.Path)
    parser.add_argument("--size", type=lambda x: int(x, 0), default=0x2000000)
    parser.add_argument("--start", type=lambda x: int(x, 0), default=0)
    args = parser.parse_args()
    capture(args.host, args.output, args.start, args.size)


if __name__ == "__main__":
    main()
