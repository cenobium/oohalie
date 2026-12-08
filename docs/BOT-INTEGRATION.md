# Integrate the CLI with a bot

## Discord bot (included)

`bot.js` is a ready Discord client. It runs the same job pipeline as the HTTP
service (`src/lib/job.js`), so a single container can serve both.

```sh
npm install                 # discord.js, already in package.json
DISCORD_TOKEN=... node bot.js
# or let server.js start it in-process:
DISCORD_TOKEN=... DEOB_API_KEY=... node server.js
```

Commands, registered on startup:

| Command | Options | Result |
|---|---|---|
| `/deob` | `file` (attachment), `mode` (`auto`/`trace`) | summary embed + `<name>.deobf.luau` attachment |
| `/detect` | `file` (attachment) | obfuscator, exact version, confidence, size |

Posting a `.lua`/`.luau` attachment in a channel the bot can read also triggers
a job. No privileged intent is required: attachments arrive with the message
object, so `MessageContent` is never requested — only `Guilds` and
`GuildMessages`.

Setup:

1. https://discord.com/developers/applications → New Application → Bot →
   Reset Token, copy it into `DISCORD_TOKEN`.
2. Invite the bot with both scopes:
   `https://discord.com/api/oauth2/authorize?client_id=<APP_ID>&scope=bot%20applications.commands&permissions=3072`
   (3072 = Send Messages + Attach Files + Embed Links).
3. Set `DISCORD_GUILD_ID` to register commands in one guild for instant
   availability; leave it unset to register globally (up to an hour to appear).

Bot variables: `DISCORD_TOKEN`, `DISCORD_GUILD_ID`, `DEOB_MAX_UPLOAD_MB`
(default 8), `DEOB_BOT_CONCURRENCY` (default 2), `DEOB_BOT_COOLDOWN_MS`
(default 8000), `DEOB_EMBED_BOT` (default 1; set 0 to keep `server.js`
HTTP-only).

### Two-process setup

A small bot worker plus a bigger web service: run `node bot.js` on the worker
with `DEOB_API_URL` pointing at the service and `DEOB_API_KEY` matching it. The
bot then uploads attachments over HTTP instead of running the pipeline itself,
which keeps the worker small.

## Integrate the CLI without the bot

Build the Rust CLI with Cargo (`src/native/target/release/luraph-deob`, or `.exe` on Windows). Point `DEOB_ROOT` at the repository root containing `src/runtime/`, `src/resources/protocol.json`, `src/python/engine/`, and `src/python/bridge.py`. Keep the Rust graph library beside the executable. Luau tools live under `src/bin/<os>-<arch>/`; complex inputs use Python or PyPy, including when the bot itself uses another language.

## Run one job

1. Save the attachment as `input.lua` or `input.luau` in an isolated temporary directory. Use absolute paths and choose the filenames yourself.
2. Spawn the executable directly with `[inputPath, "-o", outputPath]` as the argument list. Capture `stderr` for diagnostics. Detection is a separate invocation with `[inputPath, "--detect"]`: five tab-separated fields on `stdout` (`basename`, `plugin`, `confidence`, `label`, `version`), or `[inputPath, "--detect", "--json"]` for `{"obfuscator":"luraph_v15","version":"15.1",...}`. Report `version`, not the plugin name, when telling a user what they submitted.
3. Give the subprocess an end-to-end timeout and cancel its process tree if the job expires. The lifting candidate alone has a default limit of 300 seconds. Read the result before cleaning up the directory.
4. Return the resulting file as a text attachment. Treat the input and output as data.

## Classify the output

| Result | Signal |
|---|---|
| Failed | Nonzero exit code or missing output file |
| Behavior trace | `--no-devirt`, detection ID `generic`, or the file begins with `-- Devirtualization unavailable. Runtime trace follows.` |
| Partial lift | The file begins with `-- Intermediate lift; constant rounds remained when it was saved.` or contains a marker such as `error("devirt:` |
| Recovered code | The lifting process produced a file without those trace or partial markers |

Exit code `0` indicates a result was written. The result can be a trace. Detection IDs include `luraph_v14`, `luraph_v15` (including v15.1), `luarmor_client` (detection only), and `generic`. Per-round diagnostics are plain text and the CLI may keep an earlier round with better coverage.

For bot deployments, run the CLI in a restricted worker account or container. Keep access to bot credentials and unrelated files outside that worker. The CLI executes the input in its offline Luau harness.

## Use the HTTP service instead of shelling out

`server.js` wraps the CLI for a bot that cannot spawn processes itself. Run it
with `node server.js` (or the `Dockerfile` / `render.yaml` in this repository).
It has no npm dependencies.

```text
GET  /health
  -> {ok, service, version, engines:{luau, luauAst, python, nativeCli}, queue:{active, waiting, concurrency}}

POST /detect
  body: raw .lua/.luau bytes, or JSON {"source":"..."} / {"base64":"..."}
  -> {ok, obfuscator, label, version, confidence, bytes, sha256}

POST /deob
  body: raw .lua/.luau bytes, or JSON {"source"|"base64", "mode", "timeout", "budget", "best"}
  query: ?mode=auto|trace&timeout=90&budget=30&best=1
  -> {ok, status, output, stats:{functions,unliftedBlocks,unstructuredJumps},
      diagnostics, durationMs, obfuscator, label, version, confidence, bytes, sha256}
```

`status` is the classification from the table above: `lifted`, `partial`,
`trace`, `failed`, `timeout`, or `unsupported` (a Luarmor loader, which is
identified but not devirtualizable). `output` is the recovered text; send it
back as a `.luau` attachment. `diagnostics` is the CLI's `stderr`, useful when
a lift falls back but not meant for end users.

`mode=trace` is the pure-JavaScript path (`--no-devirt`) and needs no Python.
`mode=auto` prefers a full lift and falls back to a trace on its own, so the
bot only has to check `status`.

Authentication and limits:

| Variable | Effect |
|---|---|
| `DEOB_API_KEY` | When set, require `Authorization: Bearer <key>` or `x-api-key` |
| `DEOB_CONCURRENCY` | Jobs running at once (default 2) |
| `DEOB_QUEUE_MAX` | Waiters before `503` + `Retry-After` (default 32) |
| `DEOB_MAX_BYTES` | Request body cap (default 8 MiB) |
| `DEOB_JOB_TIMEOUT_MS` | Hard kill per job (default 360000) |

Jobs are isolated in child processes: the harness keeps the protocol nonce and
the Path2D replay cache in module scope, so two jobs in one process would
corrupt each other. Do not call the pipeline in-process from the bot.
