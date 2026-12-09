# Fast Luraph v15.1 Deobfuscator

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](legal/LICENSE)

An offline Luau analysis tool. It identifies supported Luraph formats, captures their VM state, and lifts the recovered control flow into readable Luau for review. It can also produce a behavior trace. Use it on scripts you own or have permission to analyze.

The main CLI is written in Rust and supports Luraph v14, v15, and v15.1. Rust handles capture, constant-recovery rounds, and control-flow analysis. The native Walk can handle some dispatchers with one captured prototype and concrete state. Complex symbolic lifting and Luau generation still use Python or PyPy.

## Quick start

Build the patched Luau tools and optimized Rust CLI on the machine that will run them. The same source build works on Windows x64, Linux x64, macOS Intel, and macOS Apple Silicon. Install Python 3.10+, Rust stable, Git, CMake, and a C++ toolchain; Node.js 18+ is needed for the reference CLI and tests.

~~~sh
python tools/build_luau.py --portable --jobs 4
cargo build --locked --release --manifest-path src/native/Cargo.toml

# Detect, recover, or capture a behavior trace
src/native/target/release/luraph-deob examples/dispatcher-v14.luau -o output/example.luau
src/native/target/release/luraph-deob input.lua --detect
src/native/target/release/luraph-deob input.lua --no-devirt
~~~

On Windows, use `src/native/target/release/luraph-deob.exe`. The Node reference CLI is available with `node src/node/cli.js <input>` or `npm start -- <input>`. Luau binaries are placed under `src/bin/<os>-<arch>/`; `LUAU_BIN` and `LUAU_AST_BIN` can override them.

By default, the tool writes the result to `output/<filename>` beside the input. The `-o` option applies to one input. The CLI may return a trace when it cannot lift an input. A trace can return exit code `0`. An `error("devirt:` marker identifies an unresolved part of a lifted result.

A Luraph v15 file can also be only the VM chunk: `return setmetatable({...}, {}):Ys(...)`, where the entry takes its bytecode buffer as argument 1. Nothing in such a file supplies that buffer, so the run records 0 statements and stops on the first buffer read. The CLI then writes the chunk's table entries as plain Luau and prints a note that the bytecode is missing. The result holds the script functions only: one named function per entry, with its maker (`function(...) return function(env) ... end end`) removed. The VM's dispatchers, opcode handlers and tables go to a separate `<output>.vm.luau` file. `src/node/luaformat.js` formats the text and keeps every token. `src/node/upnames.js` names each entry after its own body (`cameraMode`, `ragebotHitPart`) and names the environment slots from their use, so no `env[7]`, `up1` or `state[1]` read is left in a body: `env[2].CameraMode = ...` becomes `local theCameraMode = env[2]` at the top of the function. The slot parameter is `env`; a maker that keeps a second table outside the closure gets `env2`. The naming pass (`--all-locals`) then turns the obfuscator's one-letter locals into words taken from their use (`GetService("HttpService")` becomes `HttpService`). Run the loader that calls the chunk to lift the program itself.

For a bot or a service, see the [CLI integration guide](BOT-INTEGRATION.md).

## CLI options

| Option | Effect |
|---|---|
| `-o, --output <file>` | Set the output path for one input |
| `--detect` | Identify the format by inspecting the input text |
| `--no-devirt` | Capture a behavior trace |
| `--best` | Race several lifting candidates and keep the strongest result |
| `--debug` | Keep capture files and intermediate results |
| `--timeout <seconds>` | Set the wall-clock limit per Luau run. Default is 90 seconds |
| `--budget <seconds>` | Set the time budget inside the Luau environment. Default is 30 seconds |
| `--max-runs <n>` | Limit capture attempts. Default is 12 |
| `--devirt-rounds <n>` | Limit lifting rounds, subject to the per-candidate cap |
| `--cfg-json <json\|@file>` | Load offline harness configuration |
| `--json` | Emit machine-readable JSON for `--detect` and for the per-file result list |
| `--version` | Print this CLI's own name and version |

### Identifying an input

`--detect` writes one line per file, five tab-separated fields:

```text
<basename>  <plugin>  <confidence>  <label>  <version>
```

`plugin` is the driver selector (`luraph_v14`, `luraph_v15`, `luarmor_client`,
`generic`) and stays stable; `version` is the exact version from the banner
(`15.1`, `14.9`, or `-` when the banner has no minor field). `label` is the
human-readable form of the same thing. `--json` returns the same fields as an
object (or an array for several inputs):

```json
{"file":"input.lua","obfuscator":"luraph_v15","confidence":1,"label":"Luraph v15.1","version":"15.1"}
```

`PYTHON_BIN` selects the Python interpreter. `DEOB_PYPY` sets a PyPy path. With the default configuration, the CLI prefers PyPy when available for prototype captures of at least 2 MiB. `DEVIRT_MAX_FULL_LIFTS` defaults to 4 per candidate, and `DEOB_CANDIDATE_TIMEOUT_MS` defaults to 300,000 milliseconds.

## Regression fixtures

`samples/v15.1/` holds four public Luraph v15.1 inputs from
`terrorlua/obfuscator-samples`, matching the hashes in the performance table
below, plus their recorded golden outputs. `npm run test:samples` identifies,
lifts and byte-compares each one, and fails if a lift degrades into a
behaviour trace or recovers fewer functions than the recorded baseline. See
`samples/v15.1/README.md` for provenance and checksums.

~~~sh
python3 tools/build_luau.py --portable --jobs 4
npm run test:samples
~~~

## Deploy as a service

`server.js` is a zero-dependency HTTP front end over the same CLI, meant to be
called by a bot. Each job runs in its own child process, because the harness
keeps per-run state (protocol nonce, Path2D replay cache) in module scope.

~~~sh
node server.js                        # http://127.0.0.1:3000/health
~~~

`docker build -t luraph-deob . && docker run -p 3000:3000 luraph-deob` builds
the patched Luau tools inside the image, so the container needs no toolchain at
boot. `render.yaml` is a Render blueprint for exactly that Dockerfile.

| Route | Body | Returns |
|---|---|---|
| `GET /health` | - | engine availability, queue depth |
| `POST /detect` | raw `.lua` bytes | identification JSON |
| `POST /deob` | raw `.lua` bytes or `{"source"}` / `{"base64"}` | lift or behaviour trace |

Set `DEOB_API_KEY` to require `Authorization: Bearer <key>`; `DEOB_CONCURRENCY`
(default 2), `DEOB_QUEUE_MAX` (32), `DEOB_MAX_BYTES` (8 MiB) and
`DEOB_JOB_TIMEOUT_MS` (360000) bound resource use.

## Build and test

The Luau builder pins [Luau 0.739](https://github.com/luau-lang/luau/releases/tag/0.739), applies this project's runtime patches, and writes tools to the current OS/architecture directory. On macOS it uses Apple Clang without unsupported static-link flags; Windows uses MSVC when available; Linux/GCC builds use optimized release flags. Each build targets the host OS and architecture.

~~~sh
python tools/build_luau.py --portable --jobs 4
cargo fmt --manifest-path src/native/Cargo.toml -- --check
cargo test --locked --manifest-path src/native/Cargo.toml
cargo build --locked --release --manifest-path src/native/Cargo.toml
npm test
~~~

The CI matrix builds and tests Windows x64, Linux x64, macOS Intel, and macOS Apple Silicon. Set `DEOB_ROOT` only when running the CLI outside the source checkout. When `pypy3` is installed and available on `PATH`, large captures can use PyPy automatically; set `PYTHON_BIN` or `DEOB_PYPY` to override interpreter selection.

## Performance

Use the Rust `--release` build for normal runs. Its native Walk handles supported concrete dispatchers without launching the symbolic Python lifter. For larger symbolic lifts, installing PyPy and making `pypy3` available on `PATH` enables automatic selection; `--best` remains available to race candidates when completeness matters more than CPU/memory use. The chunk-hash hot loop uses a bit mask when the protocol modulus is a power of two.

The table below is a historical Windows baseline, not a current cross-platform promise. The large regression fixture is not included in this repository, so reproduce timing comparisons with the same authorized input, interpreter, machine, and CLI options.

In the Windows comparison recorded before this release was packaged, each v15.1 input was run once per CLI with the same interpreter in each pair. The outputs were identical byte for byte. Times measure the whole CLI invocation. Block counts are from the control-flow graph before structuring.

| v15.1 sample | Node/Python reference | Rust CLI | Functions | Recovered blocks | Unresolved blocks |
|---|---:|---:|---:|---:|---:|
| `2153b779fa7a87f2` | 4.50 s | 4.38 s | 3 | 6 | 0 |
| `390ea6acb88b8f9f` | 3.48 s | 3.49 s | 1 | 1 | 0 |
| `cf96f658de290478` | 6.25 s | 5.72 s | 2 | 13 | 0 |
| `e20f3887d419069f` | 3.18 s | 3.28 s | 3 | 5 | 0 |
| `99ba879f8b2ec51c` | 179.15 s | 177.47 s | 665 | 7,685 | 3 |
| **Total** | **196.56 s** | **194.33 s** | **674** | **7,710** | **3** |

In a separate synthetic v14 test, the median dropped from 466 ms to 129 ms across seven runs per build, with the same output. That test uses the native Walk.

The bundled Windows rebuild recovered 665 functions from the large fixture, with 3 unresolved blocks and zero unstructured jumps. The output passed the Luau parser. That validation run took 213.68 s.

## Project layout

| Path | Role |
|---|---|
| `src/node/` | Node CLI and reference driver |
| `src/python/engine/` | Symbolic VM lifting, control-flow reconstruction, and Luau generation |
| `src/python/bridge.py` | Worker bridge shared by the Rust and Node CLIs |
| `src/native/` | Rust CLI, capture, native Walk, and graph analysis |
| `src/runtime/` | Offline Luau harness and datatype models |
| `src/resources/` | Shared protocol configuration |
| `src/bin/<os>-<arch>/` | Local Luau executables for the current target |
| `src/tests/` | Cross-platform helper tests |
| `samples/v15.1/` | Public v15.1 fixtures and golden outputs |
| `server.js`, `Dockerfile`, `render.yaml` | Bot-facing HTTP service and deployment |
| `tools/`, `docs/`, `examples/` | Build/maintenance tools, documentation, and synthetic samples |

## License and credits

Project code is distributed under the [MIT License](legal/LICENSE). The combined engine preserves the original copyright notice for caomod2077, also credits serversadzzz.

See [third-party notices](legal/THIRD-PARTY-NOTICES.md) for Luau, the Rust build, and the Unicode data. This project is independent of Luraph and Roblox.
