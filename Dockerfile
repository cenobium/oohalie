# Luraph v15.1 deobfuscation service + Discord bot.
#
# Debian base because the pipeline needs three things at runtime:
#   node    - the CLI, harness driver, HTTP service and the bot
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

# discord.js is the only runtime dependency; installed from the lockfile.
COPY package.json package-lock.json ./
RUN npm ci --omit=dev --no-audit --no-fund

COPY . .

# Patched Luau 0.739 -> src/bin/linux-x86_64/{luau,luau-ast}
RUN python3 tools/build_luau.py --portable --jobs 2 \
    && src/bin/linux-x86_64/luau-ast examples/plain-probe.luau > /dev/null

# Fail the build early if identification regressed.
RUN node src/node/cli.js samples/v15.1 --detect --json | grep -q '"version":"15.1"'

EXPOSE 3000
HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 \
    CMD node -e "fetch('http://127.0.0.1:'+(process.env.PORT||3000)+'/health').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))"

# HTTP service; the bot starts in the same process when DISCORD_TOKEN is set.
# For a separate worker instead: `node bot.js` with DEOB_API_URL/DEOB_API_KEY.
CMD ["node", "server.js"]
