# Independent verification with Python and OCaml

[Japanese report](README.md) · [All materials](../README.md)

This verifier reads the formal inputs in the [v1.9.4.5 standard library](../interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5_library.js). Python handles Stage 1. The Stage 2 inference kernel and proof search are implemented in OCaml. The check runs locally without loading the browser interpreter.

The run on 27 December 2026 used v1.9.4.5. It preserved all 84 formal module inputs. The trace reader accepts records from v1.9.4.0 through v1.9.4.5.

## Reproduce the check

[Download the complete ZIP](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/archive/refs/heads/main.zip) and extract it. Keep this folder next to `interpreter_v1.9.4.5`. The test environment was macOS on Apple silicon with Python 3.9.6 and OCaml 5.5.1. The build uses `ocamlopt` and the OCaml Str library.

Run the following command in this folder. The script compiles the verifier, checks the 84 modules and runs extra tests. Each invocation writes to a new `new-run.XXXXXX` folder. The saved results in `results` remain intact. With the compiler and Python installed, the check runs offline.

```sh
sh ./再検証.command
```

For an extended run including reversed requests, renamed identifiers, alternative proof search and the matrix examples, use `sh ./再検証.command --extended`.

## Read the results

[Summary](results/summary.json) · [Modules](results/modules.tsv) · [Theorem statements and dependencies](results/theorems.tsv) · [Detailed output](results/checked.jsonl) · [Matrix examples](results/matrices.json)

The independent verifier checked 1,006 definitions and all 4,936 theorem declarations. Use the module name together with the theorem name to identify a declaration.

The independent and standard runs agree on the statements. Their proofs of `B.Ch13.Assm` / `SESr.unit` use different sets of named assumptions. The independent proof uses four fewer, accounting for 3,491 theorem–assumption pairs across the library compared with 3,495 in the standard run. These totals describe the proofs obtained. They do not establish that every dependency is necessary.

## Terms of use

The [MIT License](LICENSE-MIT.txt) covers the verifier, scripts and formal inputs. This guide and original verification materials and results use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Excerpts from the book and papers retain their original terms. [Terms by material](../LICENSE.md)

Copyright (c) 2026 Yuta Kimura.
