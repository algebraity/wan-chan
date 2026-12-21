# Reproducing the compression criteria

The accepted compiler is Lean 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`, with Mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. Original successful producer audits retain the actual commands, unchanged source versions, original regular object hashes, before-compilation import manifests and standard-axiom reports:

| Source | Original producer audit |
|---|---|
| `Core.lean` | [core_verification.json](core_verification.json) |
| `Criteria.lean` | [criteria_verification.json](criteria_verification.json) |
| `Supports.lean` | [supports_verification.json](supports_verification.json) |
| `Enumeration.lean` | [enumeration_verification.json](enumeration_verification.json) |
| `Slots.lean` | [slots_verification.json](slots_verification.json) |
| `Replacement.lean` | [replacement_verification.json](replacement_verification.json) |
| `Complete.lean` | [complete_verification.json](complete_verification.json) |

The final original audit checks the full nine-source closure with one fresh final kernel check and eight authenticated reuses. Each selected dependency producer has an actual original before manifest. The accepted sources and original successful audits remain frozen. Fresh reproduction must use a new private build and audit:

```sh
python -B code/T_7_2/verify_formalizations.py \
  --target T_7_2/ordinary_slice_space_compression/Complete.lean \
  --build .work/reproduce_slice_compression_001/olean \
  --output .work/reproduce_slice_compression_001/verification.json
```

Exact original producer audits can be supplied with repeated `--reuse-audit` arguments. Source hashes and original regular object bytes must match before reuse. Reused records identify their original producer and are not fresh checks. The final audit gives the exact selected producer references for its accepted scope.

Run the separate read-only finite comparison with:

```sh
python -B proofs/T_7_2/ordinary_slice_space_compression/verify.py
```

It compares both criteria with exact minimum ordinary ranks on every binary `2×2×2` tensor in all three slots, and checks the complete reconstructed coefficient arrays. This finite corroboration supplies no improved `T_7(2)` rank result and does not replace the generic Lean proof.
