# str2str-docker

A Debian-based Docker image for [str2str](https://www.rtklib.com/), a stream server utility from the [RTKLIB](https://github.com/tomojitakasu/RTKLIB) project that transfers data streams between various input and output sources (serial, TCP/IP, NTRIP, file, etc.).

## Building

```sh
docker build -t str2str .
```

## Usage

```sh
# Show help
docker run --rm str2str

# Stream from a TCP/IP source to another TCP/IP destination
docker run --rm --network host str2str \
  -in tcpcli://host:port \
  -out tcpsvr://:port

# Stream from a serial port to a TCP server
docker run --rm --device /dev/ttyUSB0 str2str \
  -in serial://ttyUSB0:9600 \
  -out tcpsvr://:9000

# Stream from an NTRIP caster
docker run --rm --network host str2str \
  -in ntrip://user:password@host:port/mountpoint \
  -out tcpsvr://:9000
```

## Options

Run `docker run --rm str2str -h` to see all available options.
