# Reproducing the formal equivalence

The accepted compiler is Lean 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`, with Mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. The exact original commands, source/object hashes, before-compilation import manifests and standard-axiom reports are retained in the byte-identical successful audits:

| Source | Original producer audit |
|---|---|
| `Extraction.lean` | [extraction_verification.json](extraction_verification.json) |
| `Residual.lean` | [residual_verification.json](residual_verification.json) |
| `Data.lean` | [data_verification.json](data_verification.json) |
| `Global.lean` | [global_verification.json](global_verification.json) |

The final audit covers all 24 actual project sources. Its one fresh check compiles `Global.lean` against 23 exactly authenticated retained objects. All selected original dependency producers include an actual before-compilation manifest; their recorded regular object bytes and source versions must match before reuse. The four accepted sources and original producer audits remain frozen. A new check creates a new private build and audit and never overwrites these records.

From the repository root, an independent fresh check of the whole closure is:

```sh
python -B code/T_7_2/verify_formalizations.py \
  --target T_7_2/residual_constant_slice_extraction/Global.lean \
  --build .work/reproduce_constant_slice_001/olean \
  --output .work/reproduce_constant_slice_001/verification.json
```

Use a new empty private directory each time. Accepted original producer audits may be supplied via repeated `--reuse-audit` arguments, provided the verifier's actual source and original regular-object checks pass. Reused rows point to their original producer; they are not fresh checks. The final audit's selected producer references identify the exact reuse plan for reproducing this scope.

The separate read-only literal check is:

```sh
python -B proofs/T_7_2/residual_constant_slice_extraction/verify.py
```

It checks the certificate's all 13,824 coefficients, 8,192 projection words, exact projection kernels, and reconstruction on all 262,144 case/input pairs. It does not solve any case, establish a full rank result or replace the universal Lean proof.
