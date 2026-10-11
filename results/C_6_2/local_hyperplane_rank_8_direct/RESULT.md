# Ordinary rank at least eight for the restricted tensor H×B→B

**Verification: CHECKED.** The complete closed Lean chain is approved, and Agent 1 independently recompiled the concluding theorem with identical source/object hashes.

The result concerns the ordinary bilinear multiplication restriction
H×B→B over F_2, where B=F_4[epsilon]/epsilon² and
H=span_F2(1,theta,theta epsilon), with theta²=theta+1. Its tensor has
shape 3×4×4. H is the restricted first-input space, not a separate
three-dimensional multiplication algebra. Every ordinary formula has at
least eight terms; the two covector families and output vectors are
independent, with zero and repeated summands initially allowed.

The checked arbitrary-length theorem is
`TanukiC62.Rank12.hyperplane_at_least_eight` in
[Final.lean](../../../lean/C_6_2/rank_12_lower_bound/Final.lean).
It derives the arbitrary-length bound from
`TanukiC62.HyperplaneCertificate.no_h_seven` in
[LowerBound.lean](../../../lean/C_6_2/local_hyperplane_rank_8_direct/LowerBound.lean)
using the proved zero-padding lemma `LocalRankNine.extend_exact` in
[Wrapper.lean](../../../lean/C_6_2/rank_12_lower_bound/Wrapper.lean).
Thus the asserted result excludes every length at most seven, rather than
only one fixed encoding.

| Workflow item | Start UTC | Stop UTC | Meaning |
|---|---|---|---|
| First recorded seven-profile computation | 2026-10-10 23:49:41 | 2026-10-10 23:49:42 | Artifact timestamps for the original exact enumeration; mathematical thinking times were not separately recorded. |
| Complete analytic direct proof | 2026-10-10 23:52:03 | 2026-10-10 23:53:40 | Creation and completion/update timestamps of the retained proof document. |
| Retained independent Agent 2 audit rerun | 2026-10-11 00:02:17 | 2026-10-11 00:02:18 | Direct enumeration of all normalized column choices and compatible matrices M. |
| Native actual-field rank certificates | 2026-10-11 00:12:33.420295 | 2026-10-11 00:12:50.247717 | Successful component audit recorded in the verification manifest. |
| Complete finite coverage kernel audit | 2026-10-11 00:43:56.988586 | 2026-10-11 01:25:31.458376 | All seven profiles, with the exact necessary field-to-packed bridge. |
| Closed seven-term impossibility theorem | 2026-10-11 01:27:42.596432 | 2026-10-11 01:27:48.443832 | Successful `LowerBound.lean` audit. |
| Arbitrary-length H lower-bound theorem | 2026-10-11 01:28:30.082370 | 2026-10-11 01:28:34.285522 | Successful `Final.lean` audit, including checked zero padding. |
| CDCL search | Not used | Not used | Variables: N/A; clauses: N/A; SAT/UNSAT: N/A. This is an auxiliary analytical/kernel result. |

The proof uses first-input contraction ranks
[0,4,4,4,2,4,4,4]. They force one of seven complete first-form lists.
An invertible unit contraction with exactly four active terms makes its
output columns a basis. Normalize that basis while retaining an arbitrary
invertible matrix M on the actual target slices. There are 904 admissible
normalized output-column choices: six profiles with 144 cases and one
profile with 40. In every case explicit necessary equations force M to
annihilate both radical coordinates, contradicting its invertibility.
There is no symmetric-decomposition assumption and no external rank theorem.

The complete argument and finite data are in
[proof.md](../../../proofs/C_6_2/local_hyperplane_rank_8_direct/proof.md),
with [certificate verifier](../../../proofs/C_6_2/local_hyperplane_rank_8_direct/verify.py)
and the seven `pattern_1.json` through `pattern_7.json` files in that directory.
The [independent columnspace audit](../../../proofs/C_6_2/local_hyperplane_rank_8_direct/agent2_columnspace_audit.py)
uses none of the supplied nullspace relations or equation-combination selectors;
its [recorded counts](../../../proofs/C_6_2/local_hyperplane_rank_8_direct/agent2_columnspace_audit.json)
and [review explanation](../../../proofs/C_6_2/local_hyperplane_rank_8_direct/agent2_audit.md)
confirm all 904 cases directly.

The formal semantic explanation is
[direct-H semantics](../../../lean/C_6_2/local_hyperplane_rank_8_direct/semantics.md),
with the arbitrary-length padding link in
[final semantics](../../../lean/C_6_2/rank_12_lower_bound/semantics.md).
The [verification manifest](../../../lean/C_6_2/rank_12_lower_bound/verification.json)
records Lean 4.34.1, pinned mathlib revision, exact source/object hashes,
commands, timing, exits, and axiom audits. The successful closed checks report only standard Lean/mathlib axioms, with no custom axiom, `sorry`, or native oracle.

The separate global rank-eleven CaDiCaL search and streamed proof verification
must be reported in its own result record; no CDCL statistics belong to this
local analytical result.
