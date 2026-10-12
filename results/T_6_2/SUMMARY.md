# Ordinary tensor rank of T_6(2) is 14

**Result: the ordinary tensor rank of multiplication in
\(\mathbb F_2[x]/(x^6)\) is exactly 14.** The rank-13 CNF was refuted by
CaDiCaL, then independently refuted again with every derived clause checked
by a separate RUP checker in RAM. An explicit fourteen-term formula supplies
the matching upper bound. All mathematical constraints used in the search
have checked Lean proofs and explanations of their semantic correspondence.

The certificate combines Lean mathematical proofs, a reviewed numeric
encoding, and an external independently checked SAT refutation. The final
Lean theorem has an explicit `NoThirteen` hypothesis; this repository does
**not** claim an unconditional Lean proof term for the external refutation.
The [complete certification argument](../../proofs/T_6_2/rank_14_certification/proof.md)
and [final Lean semantics](../../lean/T_6_2/rank_14_certification/semantics.md)
explain that boundary.

## The exact object and upper bound

Use the basis \(1,x,x^2,x^3,x^4,x^5\). Multiplication has coefficients
\(T_{ijk}=[i+j=k]\), with every term of degree at least six discarded.
There is no cyclic wraparound. An ordinary formula is
\(ab=\sum_s\alpha_s(a)\beta_s(b)c_s\), with independent arbitrary input
linear forms and actual output vectors. Repeated and zero terms are allowed;
the search makes no symmetric-rank assumption.

The [quotient and functional semantics](../../lean/T_6_2/encoding_semantics/semantics.md)
identify the genuine polynomial quotient with these coordinates and prove
that all its input linear forms are represented. Six-bit words encode all
coefficient vectors, with bit zero representing the constant coordinate.
Consequently the 216 coefficient equations describe multiplication on all
ordered input pairs. A formula of length below thirteen can be padded with
zero terms, so refuting thirteen slots excludes every smaller rank too.

The [literal fourteen-term witness](../../proofs/T_6_2/rank_14_upper_bound/witness.json)
is explained in its [proof](../../proofs/T_6_2/rank_14_upper_bound/proof.md).
[Witness.lean](../../lean/T_6_2/rank_14_upper_bound/Witness.lean) proves the
coefficient identity for the actual algebra; its
[semantics](../../lean/T_6_2/rank_14_upper_bound/semantics.md) and
[upper-bound record](rank_14_upper_bound/result.md) retain the checks.
Independent Python verification also checked all 216 coefficients and all
4,096 ordered pairs of algebra elements.

## Why the strengthened search still covers every possible formula

The [base encoder](../../code/C_6_2/encode.py), supplied with the explicit
truncated tensor by the [T6 adapter](../../code/T_6_2/search.py), introduces
234 primary variables, exact AND gates for products, and exact XOR chains
for coefficient sums. Its 5,886 variables and 19,764 clauses express the
unrestricted thirteen-term coefficient equations. The original C6 encoder
is reused only as a Boolean circuit generator with a new target tensor.

Eight packets were added to the same twenty processes after their proofs
and actual emitted literals had been reviewed. Existence normalizations
construct a new exact formula and new values for earlier auxiliaries;
necessary constraints then hold on that new formula. The final bilateral
existence theorem supplies all earlier conditions jointly, and the all-vector
packet extends that same assignment using fresh, disjoint variables.

| Epoch | Mathematical effect | New variables | Clauses | Explanation and Lean semantics |
| --- | --- | ---: | ---: | --- |
| 1 | Select first covector 32 and sort the twelve remaining whole terms. | 99 | 426 | [Proof](../../proofs/T_6_2/unit_first_form_normalization/proof.md), [Lean](../../lean/T_6_2/unit_first_form_normalization/semantics.md) |
| 2 | At least eight terms have both input forms active on span(1,x,x²,x³). | 12 | 1,008 | [Proof](../../proofs/T_6_2/local_factor_restriction/proof.md), [field bridge](../../lean/T_6_2/local_factor_restriction/semantics.md), [Boolean bridge](../../lean/T_6_2/coupled_support_packet/semantics.md) |
| 3 | Coordinate support counts in each of the three slots. | 0 | 7,140 | [Proof](../../proofs/T_6_2/monomial_slot_weights/proof.md), [Lean](../../lean/T_6_2/monomial_slot_weights/semantics.md) |
| 4 | Replace the left highest-degree slice by term (32,1,32), clear every tail's top first bit, and sort again. | 0 | 23 | [Proof](../../proofs/T_6_2/canonical_socle_normalization/proof.md), [Lean](../../lean/T_6_2/canonical_socle_normalization/semantics.md) |
| 5 | Exclude first/second masks 0,4,5,6,7 and output masks 0,8,24,40,56 at all positions. | 0 | 195 | [Support proof](../../proofs/T_6_2/ker_a2_lower_bound/proof.md), [exclusions](../../proofs/T_6_2/ker_a2_exclusion_packet/proof.md), [Lean](../../lean/T_6_2/ker_a2_exclusion_packet/semantics.md) |
| 6 | Every pair of first tails is active on each of two proved subspaces. | 0 | 330 | [Proof](../../proofs/T_6_2/tail_subspace_pair_clauses/proof.md), [Lean](../../lean/T_6_2/tail_subspace_pair_clauses/semantics.md) |
| 7 | Also fix term (1,32,32), clear the other top second bits, and restore the earlier ordering and auxiliary conditions. | 0 | 28 | [Proof](../../proofs/T_6_2/bilateral_socle_normalization/proof.md), [Lean](../../lean/T_6_2/bilateral_socle_normalization/semantics.md) |
| 8 | Support counts for all 63 nonzero vectors in every slot, using exact selected-bit parities. | 5,031 | 178,737 | [Field proof](../../proofs/T_6_2/all_nonzero_contraction_weights/proof.md), [field Lean](../../lean/T_6_2/all_nonzero_contraction_weights/semantics.md), [packet proof](../../proofs/T_6_2/all_nonzero_contraction_packet/proof.md), [packet Lean](../../lean/T_6_2/all_nonzero_contraction_packet/semantics.md) |

The coupled bound uses an explicit checked map to the four-dimensional
local algebra, with one rank-one correction, and its independently proved
rank-nine lower bound. It assumes no isomorphism between the two six-dimensional
algebras. The support/exclusion proof uses actual contraction minors, the
[square-zero pencil theorem](../../lean/T_6_2/square_zero_pencil_bound/semantics.md),
a seven-plane count, and 48 checked ordinary tensor transports. It also
independently establishes the [ordinary lower bound thirteen](rank_13_lower_bound/result.md).

After the bilateral construction, the remaining eleven terms compute the
5×5×6 tensor with coefficients [i+j=k], for input degrees at most four and
output degrees at most five. It retains the degree-five output and is not
multiplication modulo x⁵. The final all-vector input threshold is six minus
the lowest nonzero coordinate; the output threshold is one plus the highest
nonzero coordinate. Explicit checked field minors, input interchange, and
the proved Frobenius coordinate reversal establish these counts.

## Search and independent certification

The [terminal search record](rank13/result.md) and [machine record](rank13/status.json)
contain every packet hash, insertion time, worker state, and decisive result.

| Event | UTC |
| --- | --- |
| Twenty-worker continuous rank-13 search started | 2026-10-11 01:41:27.293845 |
| Worker 1 returned inline-checked UNSAT, epoch 8 | 2026-10-11 03:16:02.067882 |
| Original portfolio finished shutting down | 2026-10-11 03:16:10.021904 |
| Corrected independent replay started | 2026-10-11 03:18:35.614704 |
| Independent RUP verification succeeded | 2026-10-11 03:20:11.749581 |

The final CNF has **11,028 variables and 207,651 clauses**, with SHA-256
`7e4a01ea368fbbe65117afb512ee105d3046b3529cb2ce73966c7b53f754946e`.
The base hash in the search manifest is a different, explicitly labeled
hash. [Exact reconstruction](rank13/cnf_reconstruction.json) reproduces all
eight packets byte for byte and authenticates their current formal artifacts.

[Independent verification](rank13/independent_ram_verification.json) records
solver exit 20, checker exit 0, all 207,651 authenticated original clauses,
719,681 checked derived clauses, and an accepted empty clause. The
[RUP checker](../../code/C_6_2/rup_check.cpp) links no CaDiCaL code. It accepts
a derived clause only after unit propagation contradicts that clause's
negation, using previously accepted antecedents. Original clauses must
match a sealed RAM file, restorations must match previously saved clauses,
and acceptance requires a checked empty clause and complete consumption of
the original input.

Proof events travel directly from the
[replay driver](../../code/T_6_2/replay_cadical.cpp) to that checker through an
anonymous pipe. No derived clausal proof is saved. Retained files contain
statistics, source hashes and verification outcomes; anyone can regenerate
and independently check the refutation with the
[reproduction instructions](rank13/reproduce.md).

The [first replay attempt](rank13/independent_verification.json) is retained
as failed provenance: the older generic driver rejected the unlimited zero
setting before loading the problem. The T6 driver now implements genuine
unlimited replay, and the successful report above uses that corrected driver.
Likewise the all-vector Lean audit retains earlier missing-import failures;
they supply no proof evidence. A separate
[fresh root audit](rank13/all_nonzero_contraction_formal_verification.json)
successfully compiled all six current field/Boolean sources.

## Formal scope, manual checks, and references

The successful Lean checks use Lean 4.34.1, commit
`5045d0056413266e57c625dcd7c365b10e377c52`, and mathlib revision
`d13f23b723b8a846827a245b89c10fc7d3f11612`. The checked theorems use only
`propext`, `Classical.choice`, and `Quot.sound`; no admitted theorem or
custom rank axiom supplies a bound. Fresh audit records are linked in the
reproduction guide.

[Bridge.lean](../../lean/T_6_2/rank_14_certification/Bridge.lean), independently
[compiled again](rank13/final_bridge_formal_verification.json), proves the
ordinary lower fourteen and matching upper construction under the explicit
`NoThirteen` hypothesis. The independently checked CNF refutation and reviewed
model-extension argument establish that hypothesis outside Lean. Numeric
allocation, the compiler/runtime, and the external RUP implementation are
implementation trust boundaries. [The final manual audit](rank13/final_manual_audit.json)
records the authenticated source/object bindings and acceptance checks.

One frozen-document wording correction: bilateral semantics says twelve
tail comparisons. There are **eleven adjacent comparisons on twelve tail
terms**, exactly as its Lean `Fin 11` interface and the encoder implement.
The historical artifact remains unchanged to preserve its packet hash.

The reviewed [primary-literature interval](literature_bounds/result.md) was
13–14. [Wang's 2026 author preprint and certificate provenance](../../references/T_6_2/wang_2026/notes.md)
identify the target and provide the MIT-licensed witness data. Wang attributes
the upper construction to [Cenk–Özbudak 2011](../../references/T_6_2/cenk_ozbudak_2011/notes.md);
that paper's full derivation was not retrieved, and the explicit checked
witness is the correctness evidence here. No novelty claim is made.

Only the eight recorded packets enter this certificate. Further candidate
constraints, sampled T5 matrix-space catalogs, and pending research notes
are not premises. The independently certified cyclic
[C_6(2) result](../C_6_2/SUMMARY.md) remains separate. README.md was not edited,
and agents made no commit or push.

[The publication bridge](publication_projection/bridge.md) separates historical
whole-file commitments from the current mathematical manifests. Search timing,
clause streams, decisive seeds and verified rank evidence are preserved.
