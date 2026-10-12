# Ordinary tensor rank of P_6(2) is 17

**The ordinary tensor rank over \(\mathbb F_2\) of full multiplication of two
polynomials of degree less than six is exactly 17.** The lower bound is an
unconditional Lean theorem; a separately verified seventeen-term formula
supplies the upper bound.

The bilinear map is
\[
P_6(2):\mathbb F_2[x]_{<6}\times\mathbb F_2[x]_{<6}
\longrightarrow\mathbb F_2[x]_{<11},\qquad(a,b)\longmapsto ab.
\]
Its monomial-coordinate tensor has format \(6\times6\times11\), with
\(T_{ijk}=[i+j=k]\). All output degrees zero through ten are retained.
The lower bound quantifies independently over both input-factor families,
arbitrary output vectors and every natural formula length. Zero and repeated
terms are allowed.

## Mathematical certification

[Complete.lean](../../lean/P_6_2/rank_17_certification/Complete.lean) proves
`TanukiP62.RankSeventeenCertification.Complete.no_sixteen` and
`full_polynomial_rank_exact_seventeen`, together with the ordinary coefficient
lower-bound and exact-rank statements. The five actual theorem constants are
checked against their exact unconditional types in a separate fresh Lean
module. The [release semantics](rank_17_certification/complete_semantics.md)
and [independent semantic review](../../proofs/P_6_2/rank_17_certification/agent4_final_rank_review.md)
explain the complete scope.

The [polynomial coordinates](../../lean/P_6_2/encoding_semantics/Polynomial.lean),
[linear-functional completeness](../../lean/P_6_2/encoding_semantics/LinearForms.lean)
and [zero padding](../../lean/P_6_2/encoding_semantics/ZeroPadding.lean)
identify these statements with ordinary rank of the actual bilinear map.
An exact formula of any length below seventeen extends to sixteen terms by
adding zeros. The sixteen-term contradiction therefore supplies the universal
lower bound, including length zero.

Suppose a sixteen-term formula exists. The proved three-evaluation
normalization and output-code obstruction give an injective eight-dimensional
binary code in thirteen positions, together with its five-dimensional
syndrome map and the required labelled contraction-weight inequalities.
The complete code-cover proof then proceeds as follows:

1. The heavy-shape classification puts the syndrome multiplicities in one
   of fourteen exact frames, by invertible syndrome transformations preserving
   the original code. Repeated syndrome classes remain thirteen actual
   coordinate positions.
2. Every possible singleton choice is covered by an original checked raw
   record. Strict ordering and the exact binomial-domain cardinality prove
   exhaustion. The forbidden-triple and seventeen-triangle tags contradict
   proved model properties; a surviving transport tag supplies an actual
   invertible coordinate transformation.
3. The exact family-local target and its global offset select one of 71,524
   direct transport records. Its forward and inverse witnesses reach a
   bounded global representative index. Address checks identify the actual
   thirteen syndrome columns of that same representative.
4. One common permutation moves all thirteen code positions. The accepted
   representative matrix and inverse domain basis give an injective ordered
   generator; its saved weights equal its true Hamming weights at every
   eight-bit label.
5. The checked failed graph at each of the 2,431 actual representative indices
   excludes every necessary linear coefficient map with those fixed true
   weight bounds. Transporting the original formula's necessary map to the
   selected representative contradicts this exclusion.

The [complete composition proof](../../proofs/P_6_2/final_code_cover_composition/proof.md)
gives the transformations, permutation orientation, local and global addresses,
and weight-transfer equations in full. Its
[concrete constructor](../../lean/P_6_2/final_code_cover_composition/ConcreteFiniteFields.lean)
is instantiated by the accepted original raw getter and every actual saved
graph exclusion. The [endpoint corollary](../../proofs/P_6_2/rank_17_certification/rank_endpoint_corollary.md)
explains zero padding and the genuine-polynomial equivalence. Historical
conditional statements retain their explicit hypotheses; the final Complete
theorems supply the concrete certificate and have none of those hypotheses.

The [seventeen-term witness](../../proofs/P_6_2/rank_17_upper_bound/witness.json),
[construction](../../proofs/P_6_2/rank_17_upper_bound/proof.md) and
[Lean witness](../../lean/P_6_2/rank_17_upper_bound/Witness.lean)
prove all 396 coefficients and genuine full products. Independent native
corroboration checks all 396 coefficients and all 4,096 ordered input pairs.
The input factors of this particular upper construction may coincide; the
lower bound quantifies the two factor families independently.

## Complete finite acceptance and audit

| Component | Exact checked scope | Evidence |
| --- | --- | --- |
| Original raw record predicates | 2,731,613 records in 344 parts | [Numerical audit](output_graph_raw_syndrome_cover_verification/numerical_verification.json), [independent binding](../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/agent4_complete_numerical_binding.json) |
| Raw stream exhaustion and actual getter | All fourteen original frames, exact expected lengths and natural addresses | [Global getter audit](../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/raw_stream_join_verification_010.json), [complete recursive closure](output_graph_raw_syndrome_cover_verification/complete_raw_getter_formal_verification.json), [independent full binding](../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/agent4_complete_raw_binding.json), [raw semantic review](../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/agent4_complete_raw_review.md) |
| Fixed finite constructor fields | Heavy covers, 398 coordinate maps, 71,524 direct transports, 2,431 actual representatives and addresses | [Concrete field audit](final_code_cover_composition/concrete_finite_integration_formal_verification.md), [independent constructor binding](../../proofs/P_6_2/final_code_cover_composition/agent4_concrete_finite_integration_binding.json) |
| Saved weights | All 2,431 representatives and 622,336 eight-bit labels | [Case-weight binding](output_graph_branch_cover_verification/case_weight_bindings_kernel_verification.json) |
| Actual failed graph exclusions | Every global index 0–2,430; all 38 intervals, including the last 63 indices | [Actual getter audit](saved_graph_case_dispatch/complete_actual_graphs_verification.json), [complete recursive closure](saved_graph_case_dispatch/complete_actual_graphs_selected_closure_verification.json), [semantic correspondence](../../lean/P_6_2/saved_graph_case_dispatch/actual_semantics.md) |
| Unconditional rank endpoints | All five actual Complete theorem constants | [Release audit](rank_17_certification/complete_formal_verification.json), [exact theorem-type audit](rank_17_certification/endpoint_types_verification.json), [independent final source/object binding](../../proofs/P_6_2/rank_17_certification/agent4_final_rank_binding.json) |

The original record predicates, active and partial block sizes, boundaries,
parent bindings, root conditions and fixed coefficient labels are preserved.
Disjoint split intervals use the same case proofs and combine by exact union;
the [split-interval argument](../../proofs/P_6_2/saved_graph_case_dispatch/split_intervals.md)
explains this decomposition. Global raw cardinality and the complete actual
graph getter are proved separately from their numerical leaves.

The complete graph dependency audit authenticates all 12,563 exact original
source/object versions as accepted reuse, with zero new mathematical
compilations. The [independent whole-graph review](../../proofs/P_6_2/saved_graph_case_dispatch/agent4_complete_graph_review.md)
and [complete graph binding](../../proofs/P_6_2/saved_graph_case_dispatch/agent4_complete_graph_binding.json)
cover the actual global theorem, all 38 intervals, fixed coefficient labels
and every original successful producer record.

The final release audit covers all 13,985 transitive project source/object
pairs: 13,983 authenticated prior kernel compilations and two fresh kernel
checks for the final proof and its five direct type assertions. Both new
commands record their actual input versions before compilation and verify
those inputs afterward. The separate public reproduction command performs
a complete fresh rebuild; that costly rebuild is not claimed as already run.

The audits distinguish every exact object version consumed by each compiler
from the accepted objects selected for the final closure. Source equality is
not represented as equality between distinct compiled-object digests.
Accepted-producer reuse and fresh compilation are recorded explicitly.
The [independent final review](../../proofs/P_6_2/rank_17_certification/agent4_final_rank_binding.json)
binds the complete scopes, consumers and selected source/object versions.

All final theorem axiom reports are limited to `propext`, `Classical.choice`
and `Quot.sound`. Lean is 4.34.1, commit
`5045d0056413266e57c625dcd7c365b10e377c52`; mathlib is pinned to
`d13f23b723b8a846827a245b89c10fc7d3f11612`.
The [reproduction instructions](rank_17_certification/reproduce.md)
and [fresh release verifier](../../code/P_6_2/verify_rank17_release.py)
recompile the entire public project dependency closure in an empty scratch
directory and enforce the five exact unconditional theorem types.

## Search record and verification boundary

The rank-sixteen search began at 2026-10-11T13:19:53.153060Z. Its final
authenticated epoch-15 circuit has 22,973 variables and 578,358 clauses.
It stopped at 2026-10-12T00:03:33.290633Z with status ERROR.
The separate prefix-profile search began at 2026-10-11T16:01:51.410203Z,
with 4,236 variables and 430,961 clauses; it stopped at
2026-10-12T01:05:57.041217Z with status PROFILE_SAT_VERIFIED.
The [saved prefix-profile model and verification](prefix_refined_output_profile/sat_verification.md)
pass all 430,961 original clauses, 255 output weights and 342 conditional
bounds. This necessary data supplies no tensor formula or rank bound.
The [independent profile review](../../proofs/P_6_2/prefix_refined_output_profile_sat_verification/review.md)
and [frozen binding](../../proofs/P_6_2/prefix_refined_output_profile_sat_verification/agent4_binding.json)
check all 4,236 assignment bits and every original clause and support record.
The [independent checker](../../proofs/P_6_2/prefix_refined_output_profile_sat_verification/independent_verify.py)
reproduces that result using public files.

The [final result record](rank_17_certification/result.md) and
[machine-readable result](rank_17_certification/result.json) record the actual
search start and stop events, circuit identities, counts and verification state.
The rank certificate is the unconditional mathematical Lean proof. Any
reported clausal conclusion requires its own genuine solver terminal and
independent replay in RAM. CaDiCaL derived proof bytes were never stored on
disk. The historical baseline CNF digest is distinguished from the final
epoch-15 circuit digest.

## Literature and preserved verification history

The retained primary literature reports the interval 16–17 for this ordinary
full-product target. The [published-interval record](published_interval/result.md)
and [retained reference notes](../../references/P_6_2/wang_2026/notes.md)
identify its scope. The symmetric seventeen-term construction is an ordinary
upper bound; a symmetric-only lower search would not cover arbitrary ordinary
formulas. No outside rank assertion supplies a premise of this certification.
This closes the reviewed interval without asserting universal historical
priority.

The [earlier verification and constraint history](rank_17_certification/verification_history.md)
preserves the previous finite checkpoints, conditional endpoints and search
packet audits at their original scopes. The final release evidence above
establishes the complete unconditional result.
