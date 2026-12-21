# Ordinary tensor rank of T_7(2): verification and search

**The repository proves the ordinary interval \(16\le R(T_7(2))\le18\).**
The lower bound is an unconditional Lean theorem with a complete internal
support certificate; an explicit Lean-checked formula supplies the upper
bound. Exact rank remains unresolved. The rank-seventeen search continues
with independently reviewed necessary constraints.

The target is the actual algebra
\[
T_7(2)=\mathbb F_2[x]/(x^7).
\]
In basis \(1,x,\ldots,x^6\), its tensor is \(7\times7\times7\), with
\(T_{ijk}=[i+j=k]\). All products of degree at least seven vanish. Both
input-factor families are independently quantified and output factors have
seven arbitrary coefficients. Zero and repeated terms are permitted.

## Verified ordinary lower bound sixteen

The [complete support proof](../../proofs/T_7_2/rank_16_lower_bound/proof.md),
[literal certificate](../../proofs/T_7_2/rank_16_lower_bound/certificate.json)
and [actual containment witnesses](../../proofs/T_7_2/rank_16_lower_bound/edge_containment.md)
give a universal lower bound for independent ordinary formulas at every
natural length. All 441 actual tensor identities, 2,941 child edges,
thirty plane leaves and 200 support rules are checked in Lean. At the
full root, the 127 child bounds sum to 1,897, exceeding `126*15`;
exact hyperplane averaging forces at least sixteen active summands.

[Complete.lean](../../lean/T_7_2/rank_16_lower_bound/Complete.lean)
proves the lower bound for coefficient formulas, genuine quotient products
and arbitrary quotient-linear input functionals. The
[four direct exact type guards](../../lean/T_7_2/rank_16_lower_bound/EndpointTypes.lean)
have no certificate, outside bound or search premise. The
[semantic correspondence](../../lean/T_7_2/rank_16_lower_bound/semantics.md)
explains every finite and algebraic interpretation.

The [release audit](rank_16_lower_bound/formal_verification.json) covers all
109 source/object pairs, with 105 authenticated original compilations and
four fresh checks for the final endpoints and two generic dependencies.
The [independent review](../../proofs/T_7_2/rank_16_lower_bound/agent4_formal_review.md)
and [immutable binding](../../proofs/T_7_2/rank_16_lower_bound/agent4_formal_binding.json)
authenticate every actual original before-command manifest, imported
object tuple, literal record, cover and endpoint type. Native
corroboration remains separate from the kernel proof. The
[lower-bound result](rank_16_lower_bound/result.md),
[machine record](rank_16_lower_bound/result.json) and
[fresh-source reproduction](../../lean/T_7_2/rank_16_lower_bound/reproduce.md)
give the complete release record. No solver result is used for this bound.

## Verified upper bound eighteen

The [literal witness and coefficient proof](../../proofs/T_7_2/rank_18_upper_bound/proof.md)
give eighteen ordinary summands. The
[Lean witness](../../lean/T_7_2/rank_18_upper_bound/Witness.lean) proves all
343 tensor identities and the product for every pair of actual quotient
elements. The [successful ten-source kernel audit](../../lean/T_7_2/rank_18_upper_bound/verification.json),
[semantic correspondence](../../lean/T_7_2/rank_18_upper_bound/semantics.md),
[independent formal review](../../proofs/T_7_2/rank_18_upper_bound/agent4_formal_review.md)
and [immutable independent binding](../../proofs/T_7_2/rank_18_upper_bound/agent4_formal_binding.json)
retain its exact scope and accepted source/object versions.

The [native verifier](../../proofs/T_7_2/rank_18_upper_bound/verify.py) separately
checks all 343 coefficients and all 16,384 ordered input pairs. Its
[receipt](../../proofs/T_7_2/rank_18_upper_bound/native_verification.json) is
corroboration; the formal upper bound comes from the Lean proof of the
explicit witness. The [upper-bound result](rank_18_upper_bound/result.md)
and [current reproduction command](../../lean/T_7_2/rank_18_upper_bound/reproduce.md)
give the complete record.

## Complete unrestricted baseline

The [mathematical encoding proof](../../proofs/T_7_2/encoding_semantics/proof.md)
and [Lean semantics](../../lean/T_7_2/encoding_semantics/semantics.md) identify
the actual quotient with seven coefficient coordinates. Every arbitrary
quotient-space input linear functional is represented by its seven basis
evaluations. The arbitrary-length zero-padding theorem includes length zero.

[ActualForms.lean](../../lean/T_7_2/encoding_semantics/ActualForms.lean) proves
`actual_ordinary_bound_iff_circuit`: an ordinary algorithm of any length at
most seventeen exists exactly when the seventeen-slot baseline circuit has
an auxiliary extension. The circuit imposes no socle, sorting, nonzero,
symmetric-factor or minimality premise.

The [independent fresh baseline audit](rank17/base_formal_verification.json)
compiled all nine transitive public sources in an empty project object
directory. Every target source was pinned before the compiler commands;
every actual imported object was fixed before its command and checked
afterward. The original
[formalization audit](../../lean/T_7_2/encoding_semantics/verification.json)
is retained separately. Distinct serialized object versions are recorded
explicitly; equal source hashes do not imply equal object hashes.

The [binary adapter](../../code/T_7_2/encode.py) supplies the exact truncated
tensor to the [generic AND/XOR emitter](../../code/C_6_2/encode.py). The
[emitter audit](../../lean/T_7_2/encoding_semantics/emitter_audit_rank_17.json)
binds all 41,258 ordered clauses and 12,166 variables to the actual Lean
clause families and every gate truth table. The 357 primary bits represent
independent first, second and output factors. There are 833 pair AND gates,
5,831 term AND gates, 5,145 XOR auxiliaries and 686 final parity clauses.
All 343 coefficient equations are retained, including every zero product.

The [independent baseline review](../../proofs/T_7_2/encoding_semantics/agent4_baseline_review.md),
[binding](../../proofs/T_7_2/encoding_semantics/agent4_baseline_binding.json)
and [closed-index literal checker](../../proofs/T_7_2/encoding_semantics/verify_baseline_literals.py)
independently reconstruct every signed clause and authenticate the complete
mathematical source/object closure.

## Search record and analytic constraints

The [seventeen-term search record](rank17/result.md) and
[machine record](rank17/status.json) contain actual start/stop times,
variable and clause counts, baseline circuit identity, applied packet
identities and verification state. The search began at
2026-10-12T04:36:58.460552+00:00, with 12,166 variables and 41,258 clauses,
and ran without a time limit. It [stopped without a certified conclusion](rank17/stopped.md)
at 2026-10-13T03:27:49.129605+00:00, after approximately 22 hours 51 minutes.
The final input has ten applied packets, 12,645 variables and 177,112 clauses.
The search remains stopped pending stronger analytic constraints.
Its original circuit SHA-256 is
`d67e71b46a6c3538e5dec7675b15ee2fef21e5854252420e1f665158769ae734`.
The [controller](../../code/T_7_2/search.py) preserves the same searches
across approved additions and permits one unacknowledged addition at a time.

Analytic candidates are documented in the
[bilateral socle normalization](../../proofs/T_7_2/bilateral_socle_normalization/proof.md),
[normalized residual support](../../proofs/T_7_2/normalized_residual_support/proof.md),
[low-degree coupled support](../../proofs/T_7_2/low_degree_coupled_support/proof.md),
[residual projection support](../../proofs/T_7_2/residual_projection_support/proof.md)
and [alternating-output coupling](../../proofs/T_7_2/alternating_output_coupling/proof.md).
Their clauses may be inserted only after their full formal and numeric
approval. The live search record lists actual applied packets; a candidate
proof alone is not an applied constraint.

The [bilateral normalization has been applied](rank17/normalization_injection.md)
after a [fresh twenty-source kernel check](rank17/normalization_formal_verification.json)
and [independent complete literal binding](../../proofs/T_7_2/bilateral_socle_normalization/agent4_packet_binding.json).
Its 634 clauses and 126 comparator variables give an epoch-one circuit of
12,292 variables and 41,892 clauses. The joint existence theorem extends
the original circuit on one final formula with independent input families
and arbitrary output masks. The search continues; this addition alone
does not exclude rank seventeen.

The [residual projection packet has also been applied](rank17/residual_projection_injection.md)
after a [clean thirty-six-source joint check](rank17/residual_projection_formal_verification.json)
and [independent exact binding](../../proofs/T_7_2/residual_projection_support/agent4_packet_binding.json).
Its 455 positive clauses and no new variables give an epoch-two circuit of
12,292 variables and 42,347 clauses. At least thirteen of the fifteen
residual outputs survive deletion of coordinate six, by the closed
analytic T_6(2) lower bound thirteen. The joint theorem preserves the
original circuit and every earlier packet on the same final formula.

The [nineteen residual monomial support families are applied](rank17/residual_monomial_injection.md)
after their [clean forty-five-source joint check](rank17/residual_monomial_formal_verification.json)
and [independent mathematical, data and literal binding](../../proofs/T_7_2/normalized_residual_support/agent4_monomial_binding.json).
They add 22,201 positive clauses and no variables, giving an epoch-three
circuit of 12,292 variables and 64,548 clauses. Both input families have
thresholds `[6,6,5,4,3,2]`; the seven residual output thresholds are
`[1,2,3,4,5,6,5]`. The joint theorem preserves every earlier packet on
the same final formula. This necessary packet supplies no rank exclusion.

The [input multiplicity caps have been applied](rank17/residual_input_injection.md)
after their [clean forty-seven-source check](rank17/residual_input_formal_verification.json)
and [independent exact binding](../../proofs/T_7_2/residual_hyperplane_multiplicities/agent4_input_binding.json).
Each of masks 4,5,6,7 occurs at most twice in each normalized input family
separately. Their 3,640 signed clauses and no new variables give an
epoch-four circuit of 12,292 variables and 68,188 clauses. The complete
joint theorem includes every earlier packet on the same final formula.

The [four output XOR support families are applied](rank17/small_output_injection.md)
after their [clean forty-nine-source check](rank17/small_output_formal_verification.json)
and [independent exact binding](../../proofs/T_7_2/normalized_residual_support/agent4_small_output_binding.json).
Queries 65,72,80,96 each require six true tail evaluations. Their sixty
fresh XOR flags and 12,252 clauses give an epoch-five circuit of 12,352
variables and 80,440 clauses. The joint theorem retains input caps and
all earlier packets together. No solver conclusion has been reached.

The [high input multiplicity caps are applied](rank17/tail_hyperplane_injection.md)
after their [complete 147-source check](rank17/tail_hyperplane_formal_verification.json)
and [independent exact binding](../../proofs/T_7_2/residual_hyperplane_tail_caps/agent4_packet_binding.json).
Each mask from 8 through 63 occurs at most twice among the fifteen tails
of each independent input family. The bound uses actual full-output
hyperplane restrictions from the internal support certificate. Its
50,960 signed clauses and no new variables give an epoch-six circuit
of 12,352 variables and 131,400 clauses. The joint theorem preserves
all five earlier packets and their exact auxiliary assignments.

The [output-flag union support is applied](rank17/output_union_injection.md)
after its [complete 149-source check](rank17/output_union_formal_verification.json)
and [independent exact binding](../../proofs/T_7_2/residual_output_contractions/agent4_packet_binding.json).
At least eleven of the fifteen tails have a true flag among the four
existing output queries. Their fifteen nonzero combinations have
contraction lower bounds summing to 84, while every active tail contributes
exactly eight true evaluations. The 3,003 positive clauses reuse the same
sixty flags, giving an epoch-seven circuit of 12,352 variables and 134,403
clauses. The joint theorem preserves all six earlier packets together.

The [remaining low input multiplicity caps are applied](rank17/low_input_injection.md)
after their [complete 151-source check](rank17/low_input_formal_verification.json)
and [independent exact binding](../../proofs/T_7_2/residual_low_input_caps/agent4_packet_binding.json).
Masks 1, 2 and 3 each occur at most three times among the fifteen tails
of either input family. Mask 1's full cap four explicitly subtracts its
single canonical prefix occurrence; masks 2 and 3 have no such occurrence.
The 8,190 signed clauses and no new variables give an epoch-eight circuit
of 12,352 variables and 142,593 clauses. The joint theorem retains all
seven preceding packets, including the unchanged output flags and union.

The [input-coordinate union support is applied](rank17/input_union_injection.md)
after its [complete 153-source check](rank17/input_union_formal_verification.json)
and [independent exact binding](../../proofs/T_7_2/residual_input_flag_unions/agent4_packet_binding.json).
In each independent input family, at least nine tails have a nonzero
first-two-bit word and at least eleven have a nonzero first-three-bit
word. Actual contraction sums eighteen and forty-one, divided by the
exact detection multiplicities two and four, give these thresholds.
The 18,876 positive clauses use only existing primary bits and give an
epoch-nine circuit of 12,352 variables and 161,469 clauses. The joint
theorem preserves all eight prior packets on the same final formula,
including the original comparators and unchanged sixty output flags.

The [alternating-output coupling is applied](rank17/coupling_injection.md)
after its [complete 160-source release gate](rank17/coupling_formal_verification.json)
and [independent exact binding](../../proofs/T_7_2/alternating_output_coupling/agent4_packet_binding.json).
The actual degree-one, degree-three and degree-five output union has
support at least nine, at least ten if an equal-input tail is active in
any odd query, and at least eleven if all seven queries have such a tail.
The two input families remain independent. The 293 exact new flags,
15,643 clauses and 119,430 literals give an epoch-ten circuit of
12,645 variables and 177,112 clauses. The joint theorem retains all
nine earlier packets, including the original coefficient circuit and
unchanged output flags, on one common final formula.

The [full contraction-support formalization](../../lean/T_7_2/contraction_support/Contraction.lean)
and its [accepted inverse-minor audit](../../lean/T_7_2/contraction_support/verification.json)
prove necessary support counts on the actual tensor. Their
[semantics](../../lean/T_7_2/contraction_support/semantics.md) distinguish
field/cardinality proofs from any separately emitted Boolean clauses.

Every SAT assignment must pass the actual original clauses, all tensor
coefficients and every ordered input pair, then receive a Lean witness.
An inline UNSAT result needs a separate independent RUP replay in RAM and
a complete reviewed extension argument before an exact rank is released.
CaDiCaL proof clauses and rejected-proof diagnostics are never stored on
disk. Additional normalizations must produce one final formula satisfying
all earlier packets jointly.

The [independent RAM replay preparation](rank17/ram_replay_preparation.md)
has passed [complete code and protocol review](../../proofs/T_7_2/ram_replay_verification/agent4_preparation_review.md)
and an [immutable preparation binding](../../proofs/T_7_2/ram_replay_verification/agent4_preparation_binding.json).
Independent reconstruction matched the original clauses and exact DIMACS
bytes at epochs zero through five in that frozen review. The actual native build and ten synthetic
protocol cases passed; the production entry rejects a running search.
No T_7(2) replay or UNSAT result is claimed by these preparation checks.

The [separate replay-input extension](rank17/ram_replay_prefix_extension.md)
and [immutable independent binding](../../proofs/T_7_2/ram_replay_verification/agent4_prefix_extension_binding.json)
add exact reviewed prefixes six, seven and eight. Every ordered original
clause and DIMACS byte matches independent reconstruction, both from
public certificates and against retained approved packets. The original
native build and protocol review remain unchanged. Earlier decisive-prefix
selection tests use memory-only copies; no actual solver terminal or
production replay is inferred from them.

The [epoch-nine replay-input review](rank17/ram_replay_prefix_nine.md)
and [separate immutable binding](../../proofs/T_7_2/ram_replay_verification/agent4_prefix_nine_binding.json)
extend the independent reconstruction to all nine packets. Public-only
and retained-approved-byte checks agree on every ordered clause and the
complete 12,352-variable, 161,469-clause DIMACS bytes. The ninth packet's
same-formula theorem and all prior immutable inputs are authenticated.
The native build and earlier protocol reviews remain unchanged; no
production replay or rank conclusion follows from this input check.

The [epoch-ten replay-input review](rank17/ram_replay_prefix_ten.md)
and [separate immutable binding](../../proofs/T_7_2/ram_replay_verification/agent4_prefix_ten_binding.json)
authenticate all ten exact applied packets, including the 293 new coupling
flags. Public-only and retained-approved-byte reconstruction agree on
every ordered clause and the complete 12,645-variable, 177,112-clause
DIMACS bytes. All earlier prefix hashes and native build/protocol inputs
remain unchanged. A memory-only older-epoch selection test preserves
the actual ninth-prefix bytes; no terminal or production replay is
inferred from that test.

## Reproduction and literature

The [ordinary construction identities](ordinary_pair_transformations/result.md)
provide pair flips, merges, zero deletion, actual fixed-factor matrix
compression and finite chains of justified replacements. Their
[nine-source release audit](ordinary_pair_transformations/formal_verification.json)
and [independent complete binding](../../proofs/T_7_2/ordinary_pair_transformations/agent4_construction_binding.json)
authenticate universal coefficient and genuine quotient preservation.
The rank-two GL2 classification retains its explicit matrix-equality
and original-column-independence premises. These tools certify no
specific shorter formula or exhaustion of a construction orbit.

The [Frobenius slot permutations](ordinary_frobenius_permutations/result.md)
preserve complete exact formulas at every natural length. Seven-coordinate
output reversal identifies the actual tensor with `[i+j+l=6]`;
one common permutation acts on all terms, followed by reversal of the
selected output. The [five-source release audit](ordinary_frobenius_permutations/formal_verification.json)
and [independent full release binding](../../proofs/T_7_2/ordinary_frobenius_permutations/agent4_frobenius_release_binding.json)
authenticate all six transformations and their genuine quotient meanings.
The exact mask convention retains both output reversals. These
length-preserving identities supply construction tools, without a
specific improved upper witness or rank bound.

Lean is 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`,
and mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`.
The accepted theorem reports use only `propext`, `Classical.choice` and
`Quot.sound`. [The fresh public checker](../../code/T_7_2/verify_formalizations.py)
recompiles the complete selected project import closure in a new empty
scratch directory and records genuine before/after input versions. The
[reproduction instructions](rank17/reproduce.md) cover baseline checking,
literal reconstruction, the upper witness and the recorded search procedure.

The [reviewed primary literature](../../references/T_7_2/wang_2026/notes.md)
reports the ordinary interval 16–18. Its external lower assertion is not a
repository correctness premise: the internal proof above independently
establishes the lower bound sixteen. The explicit upper formula is retained
under its author's MIT license and checked independently. The
[Cenk–Özbudak reference notes](../../references/T_7_2/cenk_ozbudak_2011/notes.md)
state the limited retrieved scope. No exact-rank or historical-priority
claim is made here.
