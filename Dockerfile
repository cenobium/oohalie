# Luraph v15.1 deobfuscation service.
#
# Debian base because the pipeline needs three things at runtime:
#   node    - the CLI, harness driver and this HTTP service
#   python3 - the symbolic lifter (src/python/engine) for full lifts
#   luau    - built from source below, patched (see tools/build_luau.py)
#
# The Luau tools are compiled at image build time, not at boot, so cold starts
# do not pay for a C++ build.
FROM node:20-bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive \
    NODE_ENV=production \
    PYTHONDONTWRITEBYTECODE=1 \
    PORT=3000

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        python3 ca-certificates git cmake make g++ \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# No runtime npm dependencies; copy the sources straight in.
COPY . .

# Patched Luau 0.739 -> src/bin/linux-x86_64/{luau,luau-ast}
RUN python3 tools/build_luau.py --portable --jobs 2 \
    && src/bin/linux-x86_64/luau-ast examples/plain-probe.luau > /dev/null

# Fail the build early if identification regressed.
RUN node src/node/cli.js samples/v15.1 --detect --json | grep -q '"version":"15.1"'

EXPOSE 3000
HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 \
    CMD node -e "fetch('http://127.0.0.1:'+(process.env.PORT||3000)+'/health').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))"

CMD ["node", "server.js"]
