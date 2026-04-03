# Build stage
FROM debian:bookworm-slim AS builder

RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    make \
    git \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /build

RUN git clone --depth 1 --branch v2.4.3-b34 https://github.com/tomojitakasu/RTKLIB.git

WORKDIR /build/RTKLIB/app/str2str

RUN make && test -f str2str

# Runtime stage
FROM debian:bookworm-slim

COPY --from=builder /build/RTKLIB/app/str2str/str2str /usr/local/bin/str2str

ENTRYPOINT ["str2str"]
CMD ["-h"]
