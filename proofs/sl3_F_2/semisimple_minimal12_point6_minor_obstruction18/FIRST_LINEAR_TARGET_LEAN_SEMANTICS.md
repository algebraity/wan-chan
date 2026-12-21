# First actual canonical linear-target certificate

The literal representative case `[10,0,1]` has a Lean-checked contradiction for every twelve-term ordinary full-factor solution in its displayed domains. This is one case of the existing static analytic cover. It does not complete the profile normalization, the representative cover, the point-six branch, or the rank-18 exclusion.

## Original factors and coefficient equations

`LinearTargets.lean` uses the same original factors `af, cf : Fin 12 → Fin 8 → F2` throughout. Each factor belongs to the span of its displayed five full eight-coordinate basis vectors. A factor can be zero; different original slots can repeat. Choosing five coordinates for each factor gives the original 300-vector whose slot entries are `a[t,i] * c[t,j]`. These products are derived from the original factors, rather than assumed to be an arbitrary solution of a relaxed coefficient system.

The previously checked `EncodedRows.lean` proves, for arbitrary literal profiles and full factor bases, that `packedSourceRows` and `packedSourceRhs` encode all 256 full coefficient equations. Its proof uses `CoefficientRows.lean` and retains all eight coordinates of both full outer factors. The generic `LinearTargetLeaf.ordinary_impossible` first derives these equations from the twelve original factors, then applies a closed linear contradiction.

## Closed contradiction and actual target

For `[10,0,1]`, the exported leaf contains the twelve literal profiles, the two full five-vector bases for each slot, the 256 raw coefficient rows and right-hand bits, and the four cited indices `[28,92,156,220]`. The kernel checks that every cited index is below 256, that each cited row and bit equal the corresponding generic packed row and bit, and that their XOR is `0 = 1`. Only cited raw rows are checked against the generic packed rows; no conclusion depends on the unused raw rows. `LinearTargetLeaf.source_impossible` proves this cited-row criterion sufficient directly from `SourceHolds`.

`CanonicalTarget.lean` proves the actual target equality. The physical middle basis is `[1,4,64,128]`, with coordinate indices `[0,2,6,7]`. Closed kernel proofs identify these vectors with coordinate units and match all 256 target bits to `tauTab`. The theorem `canonical_target_eq` then uses the actual `tau` table theorem to identify `restrictionTarget canonicalW` with the literal packed target. This is not a Python target-equality assumption.

The public conclusion `linearLeaf_10_0_1_ordinary_impossible` consequently takes the actual canonical tensor restriction, the original twelve full factors, and their displayed full-domain memberships. It does not require a separately supplied relaxed source solution or any extra diagonal common-point equations.

## Frozen inputs, byte checks and isolated gate

`generate_sem12_linear_target_lean.py` authenticates the frozen analytic `proof.py`, reads the preserved certificate shards, checks the selected static certificate, and exports `CanonicalTarget.lean` and `LinearLeaf10_0_1.lean`. The reproducer checks their exact bytes before and after the build. It authenticates the analytic master data, all eight `frozen_files`, and all six named dependencies; the Lean kernel independently checks the exported contradiction and target meaning.

Fresh gate: `code/sl3_F_2/verify_sem12_first_linear_target_lean.py`.

- Receipt: `lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/first_linear_target_verification.json`, SHA-256 `5c9ac313cbbaecd4c6cfa9e0dd75cd5e5bb85a2acefe45974b22a00851c95685`.
- Three new sources were rebuilt in a fresh isolated library in 13.349288 seconds; four prior freshly built coefficient/ordinary objects were authenticated and reused.
- The gate authenticates 29 formal source pins, 266 prior source/object/log/tool/input pins, 15 analytic input pins and both generated export bytes.
- Seven exact public axiom gates contain only `propext`, `Classical.choice`, and `Quot.sound`. There are no new native premises.
- The build does not call a solver, create a CNF, change production, or modify any frozen earlier source or receipt.

The 942 plain linear-target representatives, the 76 linear-target cases needing extra common-point evaluations, the nonlinear minor chains, common-point leaves and forced-zero leaves remain separate. The actual count/profile normalization and the transport from arbitrary original decompositions to the literal representatives also remain separate.
