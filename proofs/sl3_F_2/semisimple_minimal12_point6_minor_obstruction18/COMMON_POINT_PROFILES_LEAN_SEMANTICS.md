# Literal common-point profiles and original middle counts

The finite parity and middle-point count obligations for all 896 `COMMON_POINT_XOR` representative records are now checked in Lean. The public original-factor theorem keeps the physical rank-four point and both original outer support containments explicit. The actual normalization/transport and complete point-six exclusion remain separate.

## The same six original slots

An embedding `e : Fin 12 ↪ Fin r` identifies the same twelve selected original slots in an arbitrary ordinary decomposition `D` with `D.eval = tau`. Each selected original middle factor has its full evaluations on four supplied physical vectors `W` equal to its literal four-bit profile. The original remainder is exactly the image under `e` of the profiles whose selected-center bit (bit 2) is zero. No new factorization or reordered factor family is introduced.

`CommonPointProfiles.lean` proves that the existing full sum-zero theorem for these six original middle columns forces their literal profile sum to vanish in every one of the four coordinates. A nonzero literal parity therefore contradicts the actual tensor identity.

The required middle-point count is also derived, rather than assumed. If `y = sum_h z[h] W[h]`, the original evaluation `D.b(e(t))(y)` equals the dot product of the literal profile with `z`. The proof identifies the actual middle support on the six original slots with the image of the finite literal support, and preserves its cardinality through the injective original-slot embedding. Thus a kernel-checked literal count at least two supplies the old common-point theorem's middle-count premise.

The physical point still must have actual contraction rank four, and both original outer point supports must be contained in this same six-slot remainder. These are explicit mathematical premises of `all_common_point_case_original_impossible`; this gate does not claim to derive them from an arbitrary decomposition or a normalized case index.

## Exact finite table

The frozen analytic certificate shards contain 896 distinct common-point representative keys. They use 175 distinct `(profile representative, physical point)` pairs and 24 distinct profile lists. `generate_sem12_common_point_profiles_lean.py` authenticates and checks these preserved certificates, then emits the 175 literal profile/point-coordinate pairs and the exact mapping of all 896 keys to those pairs.

For every pair, the Lean kernel checks that exactly six profiles have selected-center bit zero, that a displayed profile parity bit is one, and that at least two of the six profiles evaluate nontrivially at the displayed point coordinates. A generic original-factor theorem then excludes every entry under the explicit physical point and support premises above. All original lengths, zero factors, repeated factors and full original middle lifts are permitted.

No tensor target is imported from Python into this conclusion: the theorem assumes the original full equality `D.eval = tau` and applies the previously proved actual common-point lemma.

## Isolated gate and scope

`code/sl3_F_2/verify_sem12_common_point_profiles_lean.py` rebuilt the two new sources in a fresh isolated library in 15.713577 seconds. It authenticated 25 formal source pins, 53 prior source/object/log/tool/input pins and 15 frozen analytic input pins, and checked the generated source bytes before and after compiling. It reused the preserved common-point object; no earlier source or receipt was changed.

The frozen receipt `lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/common_point_profiles_verification.json` has SHA-256 `5c2f62e7eca57aa1c49cb4a9c7b52df533f8e2ac329506d7258f0be3bd63eb71`. All nine public axiom gates contain only `propext`, `Classical.choice`, and `Quot.sound`; there is no new native premise. No solver or CNF was created, and production was unchanged.

The exact case mapping is byte checked against the frozen certificate records. Its completeness as a reduction from every original SEM12 point-six decomposition requires the separate selected-profile count/normalization, actual geometry, support extraction and representative transport theorems. This gate makes no whole-branch, global-rank or extension-field rank claim.
