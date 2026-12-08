# Integrate the CLI with a bot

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
