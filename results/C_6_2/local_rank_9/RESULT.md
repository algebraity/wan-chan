# Ordinary rank nine for the native four-dimensional local factor

**Verification: CHECKED.** The complete closed lower-bound chain and the native nine-term upper witness passed Lean kernel checking; the exact local rank is nine.

The result is ordinary tensor rank nine over F_2 for
B=F_4[epsilon]/epsilon², in basis (1,theta,epsilon,theta epsilon),
where theta²=theta+1. It is the native four-dimensional factor in the
explicit checked CRT coordinate change for F_2[x]/(x⁶−1). Both input
covectors are unrestricted independent F_2 covectors; the result is not
a rank statement over F_4 or a symmetric-only decision problem.

The checked lower theorem is `TanukiC62.LocalRankNine.at_least_nine` in
[Local.lean](../../../lean/C_6_2/rank_12_lower_bound/Local.lean).
It consumes the closed H obstruction and the proved unit isotopy,
selected-term removal, and zero-padding lemmas in
[Wrapper.lean](../../../lean/C_6_2/rank_12_lower_bound/Wrapper.lean).
The upper witness is `TanukiC62.LocalNineWitness.exact_native` in
[LocalUpper.lean](../../../lean/C_6_2/rank_12_lower_bound/LocalUpper.lean),
which checks all 64 actual-field coefficients of a nine-term ordinary formula.
Together these give the exact ordinary rank nine.

| Workflow item | Start UTC | Stop UTC | Meaning |
|---|---|---|---|
| First recorded local lower-bound wrapper | 2026-10-10 23:47:26 | Not separately captured | Creation time of the retained analytic rank-twelve proof containing the local argument; it is not a claimed thinking-session clock. |
| Explicit local upper witness recorded | 2026-10-11 00:21:55 | 2026-10-11 00:22:28 | Agent 2 scratch construction and final source edit before its successful coefficient check. |
| Generic local normalization/deletion wrapper audit | 2026-10-11 00:08:17.969021 | 2026-10-11 00:08:49.034572 | Successful component audit; its H obstruction was then still an explicit theorem parameter. |
| Production local upper witness kernel audit | 2026-10-11 00:36:33.892735 | 2026-10-11 00:40:50.497532 | Successful unchanged-source `LocalUpper.lean` check in the verification manifest. |
| Unconditional local lower-bound kernel audit | 2026-10-11 01:28:06.294484 | 2026-10-11 01:28:11.240643 | Successful closed `Local.lean` audit using the fully checked H obstruction. |
| CDCL search | Not used | Not used | Variables: N/A; clauses: N/A; SAT/UNSAT: N/A. This is an auxiliary analytical/kernel result. |

For the lower bound, an eight-term formula has a first covector active on
epsilon because epsilon×1 is nonzero. Its mask belongs to 4,...,15.
The complete checked twelve-unit table carries that form to mask4 by
precomposing the first input with unit multiplication and multiplying the
outputs by the inverse unit. The second input family remains arbitrary.
Restricting the first input to ker(mask4)=H deletes the selected whole term,
giving a forbidden seven-term H formula. Zero padding handles every shorter
formula. This proves the arbitrary-length lower bound nine.

The upper construction tensors rank-three field and dual-number Karatsuba
formulas. Its first and second masks are
[1,4,5,2,8,10,3,12,15], and its corresponding output masks are
[15,12,12,5,4,4,10,8,8]. Equality of the two input masks is a feature of this
particular upper witness and is not imposed in the lower proof.

The full argument, native upper table, normalization table, and final factor
counting are in
[rank-twelve analytic proof](../../../proofs/C_6_2/rank_12_lower_bound/proof.md).
The [normalization verifier](../../../proofs/C_6_2/rank_12_lower_bound/verify_normalization.py)
checks units, covectors, and every input pair under the actual isotopy.
The critical [H proof/certificates](../../../proofs/C_6_2/local_hyperplane_rank_8_direct/proof.md)
and its [independent columnspace audit](../../../proofs/C_6_2/local_hyperplane_rank_8_direct/agent2_columnspace_audit.py)
are retained for verification. The genuine CRT coefficient identification is
checked in [CRT.lean](../../../lean/C_6_2/rank_12_lower_bound/CRT.lean).

The [semantic explanation](../../../lean/C_6_2/rank_12_lower_bound/semantics.md)
and [verification manifest](../../../lean/C_6_2/rank_12_lower_bound/verification.json)
give the exact native/quotient correspondence, pinned toolchain,
source/object hashes, commands, timings and axiom audits. The complete closed H and local lower chain passed with only standard Lean/mathlib axioms and no custom axiom, `sorry`, or native oracle.

For literature context, Randriambololona's
[2012 paper](https://arxiv.org/abs/1107.0336), Definition 3.1 and Example 4.4,
identifies the local multiplication problem and gives the upper-nine
construction; the exact local question was left unsettled there.
The project's [literature review](../../../references/C_6_2/randriambololona_2012/local_search_assessment.md)
distinguishes that context from the independently proved lower bound here.
No published rank theorem is needed for correctness.
