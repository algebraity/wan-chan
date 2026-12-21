# Reproducing the joint normal form

The accepted compiler is Lean 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`, with Mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. Byte-identical original successful producer audits retain actual commands, source/object hashes, before-compilation import manifests and standard-axiom reports:

| Source | Original producer audit |
|---|---|
| `Sorting.lean` | [sorting_verification.json](sorting_verification.json) |
| `Cleanup.lean` | [cleanup_verification.json](cleanup_verification.json) |
| `Core.lean` | [core_verification.json](core_verification.json) |
| `Joint.lean` | [joint_verification.json](joint_verification.json) |
| `Complete.lean` | [complete_verification.json](complete_verification.json) |

The final original scope includes all 184 sources, one fresh final check and 183 exact accepted reuses. Its selected producers include the clean approved odd-output scope after the historical audits; each selected dependency producer has an actual original before manifest. Accepted sources and original successful audits are frozen. Reproduction creates a new private build and audit:

```sh
python -B code/T_7_2/verify_formalizations.py \
  --target T_7_2/joint_constant_slice_normal_form/Complete.lean \
  --build .work/reproduce_joint_constant_001/olean \
  --output .work/reproduce_joint_constant_001/verification.json
```

Exact accepted original producer audits may be supplied through repeated `--reuse-audit` arguments. Actual source bytes and original regular object bytes must match before reuse. The final audit names its complete selected producer plan. A reused row refers to its original check and is not a new compilation. Before manifests may never be overwritten or reconstructed.

The new proof is universal and has no new finite certificate or solver packet. It imports the frozen constant-slice and ten-representative literal proofs, together with the original circuit and prior universal necessary predicates. Their own read-only literal verifiers and reproduction instructions remain in their corresponding directories.
