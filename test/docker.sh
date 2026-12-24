#!/usr/bin/env bash
# Runs a command (default: test/all.sh) in a linux/amd64 container, to test x86-64-linux on
# hosts that cannot run it natively, e.g. arm64-darwin. Binaries are built on the host first.
#
# Usage: [TEST_MODE=<mode>] test/docker.sh [command [args...]]
#   test/docker.sh
#   TEST_MODE=jit test/docker.sh test/regress.sh
#   test/docker.sh bin/wizeng.x86-64-linux --mode=int foo.wasm

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
WIZENG_LOC="$(cd "$HERE/.." && pwd -P)"
IMAGE=${WIZENG_DOCKER_IMAGE:=debian:bookworm-slim}

export TEST_TARGET=${TEST_TARGET:=x86-64-linux}

V3C=$(which v3c)
if [ ! -x "$V3C" ]; then
    echo "Virgil compiler (v3c) not found in PATH"
    exit 1
fi
VIRGIL_LOC=${VIRGIL_LOC:=$(dirname "$V3C")/..}
VIRGIL_LOC="$(cd "$VIRGIL_LOC" && pwd -P)"

if ! docker info > /dev/null 2>&1; then
    echo "Docker is not available; is the daemon running?"
    exit 1
fi

# Build everything the tests need on the host.
make -C "$WIZENG_LOC" bin/{wizeng,unittest}.$TEST_TARGET bin/unittest.wasm 1>&2 || exit $?

LOGS=/tmp/$USER/wizeng-test
mkdir -p $LOGS

TTY=
if [ -t 0 ] && [ -t 1 ]; then TTY=-t; fi

if [ $# = 0 ]; then set -- "$HERE/all.sh"; fi

# Paths are the same inside the container. The host's v3c and progress are replaced with Linux
# versions, and make only checks that the binary was already built.
exec docker run --rm --init -i $TTY --platform linux/amd64 \
    -v "$WIZENG_LOC:$WIZENG_LOC" -v "$LOGS:$LOGS" \
    -v "$VIRGIL_LOC:$VIRGIL_LOC:ro" \
    -v "$VIRGIL_LOC/bin/stable/x86-64-linux/Aeneas:$VIRGIL_LOC/bin/v3c:ro" \
    -v "$VIRGIL_LOC/test/bin/progress-x86-64-linux:/usr/local/bin/progress:ro" \
    -e USER -e TEST_TARGET -e TEST_MODE -e WIZENG_OPTS -e PROGRESS_ARGS -e BATCHING -e RAW \
    -e VIRGIL_LOC="$VIRGIL_LOC" -w "$(pwd -P)" $IMAGE \
    bash -c 'printf "#!/bin/sh\ntest -f \"\$1\"\n" > /usr/local/bin/make
             chmod +x /usr/local/bin/make
             export PATH="$VIRGIL_LOC/bin:$PATH"
             exec "$@"' bash "$@"
