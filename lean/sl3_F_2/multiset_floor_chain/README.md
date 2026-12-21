# Ordinary rank-18 lower bound: semantic composition

This formalization follows the first 126 updates of
[`replay.json`](../../../proofs/sl3_F_2/multiset_floor_chain/replay.json).
The numerical replay has 128 updates; its final two histogram updates are
unnecessary because the exact terminal Fano identity gives a contradiction
already after update 126.

**Verification status:** the generic semantic lemmas and terminal contradiction
have compiled. The finite application checks, all 126 update modules, and the
single unconditional RAM replay are being completed. Until
`unconditional_verification.json` reports
`UNCONDITIONAL_ORDINARY_BRACKET_RANK_GE_18_LEAN_VERIFIED`, this directory does
not establish an unconditional new rank bound.

## Actual mathematical object and premises

`T` is the coordinate tensor of the actual Lie bracket of
`LieAlgebra.SpecialLinear.sl (Fin 3) (ZMod 2)`. The inherited equivalence
`bilinRank_sl3` identifies its tensor rank with the basis-free bilinear rank.
The trace tensor `tau` differs by the invertible Gram matrix in one mode;
`rank_tau_eq` identifies these two ordinary ranks.

`ChainBounds` quantifies over every actual 17-term decomposition of `T` and
all three families `famT D m`. Its six point floors and seventy plane floors
therefore transport under every checked algebra automorphism. No search ansatz,
projectivity, distinct-factor constraint, or triple-free assumption is used.
The point-CNF bridge uses nonzero retained factors; this premise is discharged
by the existing ordinary rank-17 lower bound and `rawFam_ne_zero17`.

The initial state comes from the actual elementary contraction floors, the
rank-17 flag-six theorem, and all seventy restricted-pencil rank bounds. The
new finite inputs are exactly 22 restricted-three-dimensional rank bounds
(record 13 is unused) and 26 exact repeated-point multiset CNF refutations.
`C3Bounds` and `ChainPointUnsats` state those inputs explicitly.

## Checked inference semantics

* `Geometry3`, `CoverDual`, `UData`, `ULocal`, and `UApplication` prove that the
  exact integer-scaled rational dual of fourteen cover inequalities bounds
  the actual live-factor count in a three-dimensional subspace. All 3,092
  dual systems and all 2,114 unique geometries are checked with kernel
  reduction. Every application checks its right-hand sides against its
  own recorded prior state. A C3 application instead transports an actual
  restricted-tensor rank bound through a checked algebra automorphism.
* `SpanChecks` proves equality of actual vector spans from mutual binary
  reduction-to-zero checks. It does not require the order-sensitive echelon
  row lists to be equal.
* `DomainApplication` and `DirectionApplication` apply the full-domain
  histogram theorem to the actual retained family, over all 256 vectors.
  They check every pointwise lower-weight bound, span identification,
  prefix count, and exact all-moments Farkas certificate. The first moment
  is an inequality and the sole equality is total histogram mass. All
  minimum-zero coefficients are zero, so the minimum-zero premise is
  weakened to zero. Integer ceiling in the direction pair bound is included.
* `PointLinear`, `PointBridge`, and `PointApplication` prove that retaining
  factors which annihilate a plane and projecting to six coordinates
  preserves nonzero factors and every cover count. `Point.encode_sat`
  supplies the full canonical satisfying assignment, including the
  one-direction positive threshold counters and lex ordering. Thus an
  exact refutation of this CNF excludes the asserted actual live count.
  Each of the 26 finite projections and cover pairings is kernel-checked.
* `ChainStep000` through `ChainStep125` combine only previously established
  point and plane floors. `State` proves that every representative upgrade
  transports to its full automorphism orbit. `Main` composes all 126 updates.
* `Terminal` checks the five final bounds: weight at 104 is at least 7,
  and four planes in its Fano three-space have live counts at least
  14,16,16,16. `terminal_fano_impossible` proves their sum equals four times
  a live count at most 17. Thus 69 ≤ 68, excluding every 17-term decomposition.

The persistent theorem `rank_T_ge_18_of_inputs` is deliberately explicit
about the finite inputs. Its conclusion is the ordinary tensor-rank bound,
not a bound on the auxiliary relaxation. The unconditional replay below
supplies every one of these inputs in the same imported Lean environment.

## RAM-only unconditional replay

[`verify_rank18_lean_ram.py`](../../../code/sl3_F_2/verify_rank18_lean_ram.py)
reads the live anonymous-memfd metadata from
`.work/sl3_F_2/subspace3_ram` and `.work/sl3_F_2/points_ram`. It validates the
exact CNF manifests and proof byte/hash pairs, generates 22 C3 and 26 point
modules in `/dev/shm`, and verifies each LRAT using Lean's proved reflective
checker. It compiles these modules to tmpfs OLeans, imports all 48 together
with `Main`, proves `C3Bounds` and `ChainPointUnsats`, and checks unconditional
rank bounds for `T`, `tau`, and the actual basis-free Lie bracket. The final
theorem also combines the lower bound with the inherited rank-19 upper bound.

No new LRAT histories, certificate-bearing source, certificate-bearing OLeans,
or native compiler files are persisted. Only the JSON verification audit,
source hashes, proof hashes, and Lean output survive the transient directory.
The live memfd holders are generated by `hold_subspace3_ram.py` and
`hold_points_ram.py`; their release files must remain absent during replay.

With the holders live and the persistent semantic modules compiled, run from
repository root:

```sh
python code/sl3_F_2/verify_rank18_lean_ram.py --cpus 12,13,14,15
```

The LRAT Boolean checks use `native_decide`, matching the existing project
certificate framework. This adds the explicitly printed native-evaluation
axioms to the trust basis, in addition to the standard Lean axioms
`propext`, `Classical.choice`, and `Quot.sound`. The final audit prints the
complete used axiom list; no admission, `sorryAx`, or unresolved mathematical
premise is accepted. The geometry, arithmetic, projection, histogram tables,
and state update checks use kernel reduction instead of native evaluation.
