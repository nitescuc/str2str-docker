#!/bin/sh
set -e

# ── Required variables ──────────────────────────────────────────────────────
: "${SERIAL_PORT:?SERIAL_PORT is required (e.g. /dev/ttyUSB0)}"
: "${SERIAL_BAUD:?SERIAL_BAUD is required (e.g. 115200)}"
: "${NTRIP_HOST:?NTRIP_HOST is required (e.g. caster.example.com)}"
: "${NTRIP_PORT:?NTRIP_PORT is required (e.g. 2101)}"
: "${NTRIP_MOUNTPOINT:?NTRIP_MOUNTPOINT is required (e.g. MYMOUNT)}"
: "${NTRIP_USER:?NTRIP_USER is required}"
: "${NTRIP_PASSWORD:?NTRIP_PASSWORD is required}"

# Additional str2str flags (e.g. "-b 1" to output raw bytes, "-t 0" trace level)
EXTRA_FLAGS="${EXTRA_FLAGS:-}"

# ── Serial input string ─────────────────────────────────────────────────────
# Format: serial://port[:baud[:bytesize[:parity[:stopbits[:fctr]]]]]
SERIAL_STR="serial://${SERIAL_PORT#/dev/}:${SERIAL_BAUD}:8:n:1:off"

# ── NTRIP connection string ─────────────────────────────────────────────────
# Format: ntrip://user:password@host:port/mountpoint
NTRIP_STR="ntrip://${NTRIP_USER}:${NTRIP_PASSWORD}@${NTRIP_HOST}:${NTRIP_PORT}/${NTRIP_MOUNTPOINT}"

echo "==========================================="
echo "  str2str RTK bridge starting"
echo "  Mode        : ${NTRIP_MODE}"
echo "  Serial port : ${SERIAL_PORT} @ ${SERIAL_BAUD} baud"
echo "  NTRIP host  : ${NTRIP_HOST}:${NTRIP_PORT}/${NTRIP_MOUNTPOINT}"
if [ -n "${TCP_OUT_PORT}" ]; then
    echo "  TCP output  : :${TCP_OUT_PORT}"
fi
echo "==========================================="

socat tcp-listen:${TCP_OUT_PORT},reuseaddr,fork file:${SERIAL_PORT},raw,b${SERIAL_BAUD} &
str2str \
    -in  "${NTRIP_STR}" \
    -out tcpcli://localhost:${TCP_OUT_PORT} \
    ${EXTRA_FLAGS}
