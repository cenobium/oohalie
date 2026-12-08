# Luraph v15.1 fixtures

Public inputs used by `npm run test:samples`. They are Luraph's own output
(`-- This file was protected using Luraph Obfuscator v15.1 [https://lura.ph/]`),
which is what makes them worth keeping: the harness sees a real v15.1 VM, not a
synthetic stand-in.

## Where they came from

`terrorlua/obfuscator-samples`, directory `Luraph/v15.1`:

    https://github.com/terrorlua/obfuscator-samples/tree/main/Luraph/v15.1

These are the same fixture hashes quoted in `docs/USAGE.md` (Performance), so
the recorded function counts there can be checked against this checkout.

| File | SHA-256 (input) | Bytes | Functions | Output |
|---|---|---:|---:|---|
| `390ea6acb88b8f9f.lua` | `016962563b95c01309a9b41d696cac2b6303c968088dfc59bb551a0de3b89949` | 286,257 | 1 | `print("blah blah")` |
| `2153b779fa7a87f2.lua` | `73f876c6f2bd2c610b0e8aed0581f1f85194b94c53707c635c9269dcb4991038` | 280,360 | 3 | `expected/2153b779fa7a87f2.luau` |
| `cf96f658de290478.lua` | `4377a7001eacc1dc0d45913868b554003e3487e1f586bd270e0c99981ccae0f2` | 356,561 | 2 | `expected/cf96f658de290478.luau` |
| `e20f3887d419069f.lua` | `9cc2d0dccf294d50f6ebc9c343b1f7c3013ec0c7b65db38133c5fdea08cfbc4d` | 345,141 | 3 | `expected/e20f3887d419069f.luau` |
| `stage_late_1_plain.lua` | `52b829609ca1074d1cfd9b963515e781e7eb654078ac299a49a1cea07bb2a061` | 613,312 | 35 | `expected/stage_late_1_plain.luau` |

`stage_late_1_plain.lua` is not from that repository: it is a user-supplied
v15.1 sample (599 KB, one line of code behind the header comment) submitted as
a partial lift — 35 functions with three blocks left as
`error("devirt: ...")` markers. It is kept because it is the only fixture here
that exercises two lifter paths the public ones never reach:

- a lazy constant whose decoded value is `nil` (the harness answers `null`,
  dump overrides drop it, and the branch used to stay unresolved forever);
- a store of a run-time computed value into a handler's proto array (the
  instruction-decrypt routine, value built from a live VM register).

With both handled it lifts to 35 functions, 0 unlifted blocks, 0 unstructured
jumps in about 11 s, and that is the golden above. A regression on either path
brings the markers straight back, which is why it is vendored.

The four are synthetic VM-torture scripts (they exercise the dispatcher, not a
real payload). `print("blah blah")` for `390ea6ac` is independently recorded by
two public v15.1 deobfuscators, so it is a genuine golden, not one this tool
wrote for itself.

`expected/` for the other three was recorded from this checkout on the date of
`1.1.0`; the function counts above are the independent cross-check. Regenerate
with `node tools/run_samples.js --keep` only after confirming a change is a
real improvement, and review the diff before committing it.

The 1.5 MB `99ba879f8b2ec51c.lua` fixture is deliberately not vendored: it is a
real script payload, it needs ~8 minutes per full lift, and it does not fit the
"keep the repository small" budget.

## Running

```sh
python3 tools/build_luau.py --portable --jobs 4   # once per machine
npm run test:samples
```

Each fixture is identified with `--detect`, lifted, and compared byte for byte
with `expected/`. Any fallback to a behaviour trace counts as a failure.

## Legal

These files are third-party obfuscator output, kept solely as analysis
fixtures for this repository's regression suite. Analyze only scripts you own
or are authorised to analyze.
