# Earlier verification history for P_6(2)

This archive preserves the earlier finite checkpoints, conditional endpoints
and search-packet audits. Statements that the rank was unresolved or that
a check was pending describe those earlier verification scopes. The
[completed unconditional result](../SUMMARY.md) provides the current proof
and final audit evidence.

# Preserved verification and constraint checkpoints

**Exact ordinary rank is unresolved.** The repository has a Lean-verified
seventeen-term upper bound and audited searches for a sixteen-term formula.
The reviewed published interval is16–17; its outside lower certificate is
not a repository correctness premise. An independent lower-sixteen support
certificate is awaiting its separate complete Lean formalization.

For the candidate analytic lower bound, all fourteen original raw streams
and their actual expected-length getter have passed Lean, including the
complete raw dependency audit. Actual saved-graph exclusions cover all 2,431
representatives, and the assembled global graph theorem has passed Lean.
The complete graph dependency audit has also passed. Independent final
bindings and the unconditional rank composition are required before an exact
rank of seventeen can be released.

The object is full polynomial multiplication
F2[x]_<6 × F2[x]_<6 → F2[x]_<11. All output coefficients0..10 are retained.
Its396tensor coefficients are T[i,j,k]=[i+j=k], with dimensions6×6×11.
Ordinary formulas permit arbitrary independent first and second covectors,
arbitrary eleven-coordinate output vectors, zero terms and repeated factors.
Neither quotient-ring multiplication nor symmetric rank is the target.

## Verified mathematics and complete baseline

The [genuine polynomial model](../../../lean/P_6_2/encoding_semantics/Polynomial.lean)
constructs actual bounded-degree polynomial spaces and their coordinate
equivalences. [LinearForms.lean](../../../lean/P_6_2/encoding_semantics/LinearForms.lean)
proves every actual input linear functional has coordinate coefficients.
[ZeroPadding.lean](../../../lean/P_6_2/encoding_semantics/ZeroPadding.lean) extends
every ordinary formula of length at most16, including zero, to sixteen slots.

[Complete.lean](../../../lean/P_6_2/encoding_semantics/Complete.lean) proves both
directions between an arbitrary ordinary full polynomial formula of length
at most16 and the complete binary circuit, constructing all AND and XOR
auxiliaries. The [analytic circuit explanation](../../../proofs/P_6_2/encoding_semantics/proof.md),
[semantic correspondence](../../../lean/P_6_2/encoding_semantics/semantics.md),
[kernel compilation](../../../lean/P_6_2/encoding_semantics/verification.json),
[fresh isolated independent audit](../rank16/base_formal_verification.json), and
[exact ordered literal audit](../../../lean/P_6_2/encoding_semantics/emitter_audit.json)
identify precisely the mathematical and executable interfaces.

The [seventeen-term witness](../../../proofs/P_6_2/rank_17_upper_bound/witness.json),
[ordinary coefficient proof](../../../proofs/P_6_2/rank_17_upper_bound/proof.md),
[Lean theorem](../../../lean/P_6_2/rank_17_upper_bound/Witness.lean) and
[upper-bound record](../rank_17_upper_bound/result.md) establish the verified
upper bound. Its native verifier checks all396coefficients and4,096 ordered
full products. This particular formula's equal input covectors are an allowed
construction, not a restriction on the lower-bound problem.

## Persistent CDCL evidence

The full-product CDCL search started at
2026-10-11T13:19:53.153060Z without a global time limit. The unrestricted
baseline has12,824variables,43,704clauses and368 independent primary bits.
Its CNF SHA-256 is
`dcdaf1ee0de988b71f5edbf496f49ebbdc349d15cb8cd21276d3101c35dd1cd3`.
The [machine record](../rank16/status.json) and [readable record](../rank16/result.md)
contain search timing, packet epochs, variable/clause counts, complete
artifact hashes and verification state.

The full-product search ended at 2026-10-12T00:03:33.290633Z with status
`ERROR`, after 38,620.138 seconds. Its final epoch had 22,973 variables
and 578,358 clauses. It produced no certified SAT or UNSAT conclusion;
this termination is not evidence for a tensor-rank lower bound. The
separate [necessary prefix-profile search](../prefix_refined_output_profile/status.json)
and the analytic Lean verification retain their separate verification scopes.
The prefix-profile search finished at 2026-10-12T01:05:57.041217Z with
`PROFILE_SAT_VERIFIED`, after 32,645.631 seconds. Its
[saved model and reproducible check](../prefix_refined_output_profile/sat_verification.md)
pass every original clause and all support bounds. This supplies necessary
output data without input factors or a tensor formula, and proves no rank bound.
The [independent review](../../../proofs/P_6_2/prefix_refined_output_profile_sat_verification/review.md)
and [frozen binding](../../../proofs/P_6_2/prefix_refined_output_profile_sat_verification/agent4_binding.json)
authenticate 213 public inputs and independently check all 4,236 assignment
bits, every clause and the original support records. Its
[separate evaluator](../../../proofs/P_6_2/prefix_refined_output_profile_sat_verification/independent_verify.py)
can be run using only the public repository.

The [controller](../../../code/P_6_2/search.py) preserves every worker across
verified additions and allows at most one unacknowledged new epoch per worker.
The [encoder](../../../code/P_6_2/encode.py) uses independent6/6/11-bit factors,
actual Boolean AND/F2 multiplication and XOR/F2 addition, and all396 exact
coefficient equations. Every SAT witness is independently checked against
all actual original clauses, coefficients and full input pairs. A future
UNSAT release also requires independent RUP replay in RAM.

CaDiCaL derived proof bytes and raw clause-containing failure diagnostics
are never written to disk. Initial controller calibrations
passed small SAT and UNSAT cases; those implementation tests are not P6 rank
claims. The baseline and upper theorem use only Lean's standard logical
axioms. Numeric allocation, compilers, solver and independent checker retain
separate implementation boundaries.

## Pending constraints and literature scope

The [three-evaluation normalization proof](../../../proofs/P_6_2/three_evaluation_product_normalization/proof.md)
selects actual products at0,infinity,1 and makes every input row nonzero.
Its [complete joint Lean theorem](../../../lean/P_6_2/three_evaluation_product_normalization/Complete.lean),
[semantic audit](../../../lean/P_6_2/three_evaluation_product_normalization/semantics.md),
[independent compilation](../rank16/three_evaluation_formal_verification.json),
and [literal audit](../../../lean/P_6_2/three_evaluation_product_normalization/emitter_audit.json)
passed before [epoch-one injection](../rank16/three_evaluation_injection.md).
The verified packet added112
variables and580clauses, giving12,936variables and44,284clauses.
[Exact reconstruction](../rank16/epoch1_reconstruction.json) authenticates that
epoch's ordered originals. The [tail permutation argument](../../../proofs/P_6_2/tail_sorting/proof.md)
and [joint ordinary polynomial Lean theorem](../../../lean/P_6_2/tail_sorting/Complete.lean)
passed [independent compilation](../rank16/tail_sorting_formal_verification.json)
and [every-literal review](../../../lean/P_6_2/tail_sorting/emitter_audit.json)
before [epoch-two injection](../rank16/tail_sorting_injection.md). That packet
orders the thirteen complete tail terms by first factor, moving attached
second factors and outputs together, and permits equal first factors.
It adds108variables and456clauses, giving13,044variables and44,740clauses.
[Epoch-two reconstruction](../rank16/epoch2_reconstruction.json) authenticates
the complete ordered originals. The [monomial input packet](../rank16/monomial_tail_injection.md)
then added 6,864 clauses and no variables, giving 13,044 variables and
51,604 clauses. Its [point-support foundation](../../../lean/P_6_2/nonzero_input_contraction_weights/Support.lean),
[complete joint theorem](../../../lean/P_6_2/monomial_input_tail_support/Complete.lean),
[independent compilation](../rank16/monomial_tail_formal_verification.json),
[literal audit](../../../lean/P_6_2/monomial_input_tail_support/emitter_audit.json),
and [epoch-three reconstruction](../rank16/epoch3_reconstruction.json) all passed.
The [all nonzero input packet](../rank16/all_nonzero_input_tail_injection.md)
then added 1,482 variables and 73,242 clauses, giving 14,526 variables and
124,846 clauses. Its [complete ordinary polynomial theorem](../../../lean/P_6_2/all_nonzero_input_tail_support/Complete.lean),
[independent compilation](../rank16/all_nonzero_input_tail_formal_verification.json),
[exact indexing and literal audit](../../../lean/P_6_2/all_nonzero_input_tail_support/emitter_audit.json),
and [epoch-four reconstruction](../rank16/epoch4_reconstruction.json) all passed.
It enforces the six-term contraction support at every nonzero input in
both factor families, with the exact normalized prefix subtracted.
The [compact output packet](../rank16/six_rank_output_tail_injection.md)
then added 26 variables and 1,391 clauses, giving 14,552 variables and
126,237 clauses. Its [joint theorem](../../../lean/P_6_2/six_rank_output_tail_support/Complete.lean),
[independent compilation](../rank16/six_rank_output_tail_formal_verification.json),
[literal audit](../../../lean/P_6_2/six_rank_output_tail_support/emitter_audit.json),
and [epoch-five reconstruction](../rank16/epoch5_reconstruction.json) all passed.
Eight explicit full contraction inverses force at least six active tail
parities `w3 + w5 + w7` without a lower-rank premise.
The [complete output quotient packet](../rank16/output_quotient_tail_injection.md)
then added 3,211 variables and 144,040 clauses, giving 17,763 variables and
270,277 clauses. Its [complete joint theorem](../../../lean/P_6_2/output_quotient_tail_support/Complete.lean),
[independent compilation](../rank16/output_quotient_tail_formal_verification.json),
[exact literal audit](../../../lean/P_6_2/output_quotient_tail_support/emitter_audit.json),
[independent emitter review](../../../proofs/P_6_2/output_quotient_tail_support/agent4_emitter_review.json),
[formal certificate binding](../../../proofs/P_6_2/output_quotient_tail_support/agent4_formal_binding.json),
and [epoch-six reconstruction](../rank16/epoch6_reconstruction.json) all passed.
It includes all 255 nonzero quotient output words and all eight lifts per
word, with 2,040 actual checked Hankel minors. All twenty original search
processes acknowledged this addition without losing their learning.
The [Hankel factorization packet](../rank16/hankel_factor_injection.md) then
added 3,440 variables and 12,025 clauses at 2026-10-11T14:24:02.751076Z,
giving 21,203 variables and 282,302 clauses. The [full joint theorem](../../../lean/P_6_2/hankel_rank_five_tail_factorization/Complete.lean),
[independent compilation](../rank16/hankel_factor_formal_verification.json),
[literal audit](../../../lean/P_6_2/hankel_rank_five_tail_factorization/emitter_audit.json),
[independent emitter review](../../../proofs/P_6_2/hankel_rank_five_tail_factorization/agent4_emitter_review.md),
and [epoch-seven reconstruction](../rank16/epoch7_reconstruction.json) all passed.
It factors the actual 25-by-13 equal-degree pair-product difference matrix
through five coordinates. Every older primary and auxiliary value extends
without alteration; all twenty original processes retained their learning.
The [actual-column basis selection](../rank16/hankel_column_selection_injection.md)
then added 65 variables and 3,957 clauses at 2026-10-11T14:42:46.233211Z,
giving 21,268 variables and 286,259 clauses. Its [complete joint theorem](../../../lean/P_6_2/hankel_column_basis_selection/Complete.lean),
[fresh independent compilation](../rank16/hankel_column_selection_formal_verification.json),
[literal audit](../../../lean/P_6_2/hankel_column_basis_selection/emitter_audit.json),
[independent mathematical and literal review](../../../proofs/P_6_2/hankel_column_basis_selection/agent4_review.md),
[formal binding addendum](../../../proofs/P_6_2/hankel_column_basis_selection/agent4_formal_binding.md),
and [epoch-eight reconstruction](../rank16/epoch8_reconstruction.json) all passed.
The selected factor columns are actual quotient columns, ordered by tail
index; repeated selections handle rank below five, including zero. The
underlying formula, all six pre-Hankel packets and old first quotient XORs
are retained while the factor coordinates and dependent states may be
reselected. All twenty original processes acknowledged the addition.

The [existing output parity relations](../output_profile_parity_lines/injection.md)
then added no variables and 38,896 clauses at 2026-10-11T14:52:45.045810Z,
giving 21,268 variables and 325,155 clauses. Its
[complete joint theorem](../../../lean/P_6_2/output_profile_parity_lines/Complete.lean),
[independent compilation](../output_profile_parity_lines/formal_verification.json),
[literal audit](../../../lean/P_6_2/output_profile_parity_lines/emitter_audit.json),
[independent binding](../../../proofs/P_6_2/output_profile_parity_lines/agent4_formal_binding.md),
and [epoch-nine reconstruction](../rank16/epoch9_reconstruction.json) check
the complete extension. The 748 selected XOR lines use existing flags
and retain every earlier assignment value. All twenty original processes
acknowledged the addition.

The [selected-column coordinate refinement](../hankel_selected_column_coordinates/injection.md)
then added no variables and 1,001 clauses at 2026-10-11T14:54:26.705596Z,
giving 21,268 variables and 326,156 clauses. Its
[complete joint theorem](../../../lean/P_6_2/hankel_selected_column_coordinates/Complete.lean),
[fresh independent compilation](../hankel_selected_column_coordinates/formal_verification.json),
[literal audit](../../../lean/P_6_2/hankel_selected_column_coordinates/emitter_audit.json),
[independent binding](../../../proofs/P_6_2/hankel_selected_column_coordinates/agent4_formal_binding.md),
and [epoch-ten reconstruction](../rank16/epoch10_reconstruction.json) check
the complete extension, including the parity lines. First selections have
unit coordinates and repeated selections have zero coordinate rows, with
no selected-column independence premise. All old formula values, selectors,
factor columns and first quotient XORs are retained; coordinates and their
dependent gates may be reselected. All twenty original processes
acknowledged the addition.

The [tail-prefix product avoidance](../tail_prefix_product_avoidance/injection.md)
then added no variables and 52 clauses at 2026-10-11T15:01:00.614354Z,
giving 21,268 variables and 326,208 clauses. Its
[complete joint theorem](../../../lean/P_6_2/tail_prefix_product_avoidance/Complete.lean),
[fresh independent compilation](../tail_prefix_product_avoidance/formal_verification.json),
[literal audit](../../../lean/P_6_2/tail_prefix_product_avoidance/emitter_audit.json),
[independent binding](../../../proofs/P_6_2/tail_prefix_product_avoidance/agent4_formal_binding.md),
and [epoch-eleven reconstruction](../rank16/epoch11_reconstruction.json)
check the simultaneous normalization. Duplicate prefix products are absorbed
and tails sorted; primary values and auxiliaries may be rebuilt. The actual
rank-one Hankel classification makes every tail quotient column and hence
every factor-coordinate column nonzero. All prior packets, including the
parity lines and selected coordinates, are satisfied. All twenty original
processes acknowledged the addition.

The [nonzero actual and selected column packet](../nonzero_hankel_factor_columns/injection.md)
then added no variables and eighteen clauses at 2026-10-11T15:25:11.406913Z,
giving 21,268 variables and 326,226 clauses. Its
[complete joint theorem](../../../lean/P_6_2/nonzero_hankel_factor_columns/Complete.lean),
[fresh independent compilation](../nonzero_hankel_factor_columns/formal_verification.json),
[literal audit](../../../lean/P_6_2/nonzero_hankel_factor_columns/emitter_audit.json),
[independent binding](../../../proofs/P_6_2/nonzero_hankel_factor_columns/agent4_formal_binding.md),
and [epoch-twelve reconstruction](../rank16/epoch12_reconstruction.json)
check the same-assignment implication. Repeated selections remain allowed;
there is no rank-five or selected-column independence premise. All twenty
original processes acknowledged this addition.

The [full output parity-check factorization](../hankel_output_parity_check_factorization/injection.md)
added 960 variables and 3,452 clauses at 2026-10-11T15:32:49.722114Z,
giving 22,228 variables and 329,678 clauses. Its
[complete joint theorem](../../../lean/P_6_2/hankel_output_parity_check_factorization/Complete.lean),
[independent 116-module compilation](../hankel_output_parity_check_factorization/formal_verification.json),
[literal audit](../../../lean/P_6_2/hankel_output_parity_check_factorization/emitter_audit.json),
[independent binding](../../../proofs/P_6_2/hankel_output_parity_check_factorization/agent4_formal_binding.md),
and [epoch-thirteen reconstruction](../rank16/epoch13_reconstruction.json)
authenticate the existential factor re-selection and every original clause.
The normalized coordinates annihilate the actual eight-dimensional output
map, with five strictly increasing selected indices. The actual Hankel
quotient may still have rank less than five. All twenty original processes
acknowledged this addition.

The [prefix-conditioned support addition](../prefix_conditional_output_support/injection.md)
added four variables and 1,303 clauses at 2026-10-11T15:43:52.793777Z,
giving 22,232 variables and 330,981 clauses. Its
[complete joint equivalence](../../../lean/P_6_2/prefix_conditional_output_support/Complete.lean),
[independent compilation](../prefix_conditional_output_support/formal_verification.json),
[literal audit](../../../lean/P_6_2/prefix_conditional_output_support/emitter_audit.json),
[independent binding](../../../proofs/P_6_2/prefix_conditional_output_support/agent4_formal_binding.md),
and [epoch-fourteen reconstruction](../rank16/epoch14_reconstruction.json)
check a same-assignment extension after every earlier packet. The three
actual contraction bounds use no saved-profile premise and preserve all
old states. All twenty original processes acknowledged this addition.

The [342 prefix-conditioned support bounds](../all_prefix_conditional_output_support/injection.md)
added 741 variables and 247,377 clauses at 2026-10-11T15:58:33.176537Z,
giving 22,973 variables and 578,358 clauses. The
[170-module joint theorem](../../../lean/P_6_2/all_prefix_conditional_output_support/Complete.lean),
[independent compilation](../all_prefix_conditional_output_support/formal_verification.json),
[fresh finite compilation](../all_prefix_conditional_output_support/finite_formal_verification.json),
[literal audit](../../../lean/P_6_2/all_prefix_conditional_output_support/emitter_audit.json),
[independent binding](../../../proofs/P_6_2/all_prefix_conditional_output_support/agent4_formal_binding.md),
and [epoch-fifteen reconstruction](../rank16/epoch15_reconstruction.json)
authenticate the actual minors, complete scopes and same-assignment
extension. The three prefix DAGs retain all old values and evaluate actual
output coordinates. All twenty original processes acknowledged it.

## Necessary output-profile experiment

The [standalone profile record](../output_profile/result.md) studies thirteen
arbitrary eight-bit columns satisfying exactly those 255 support lower
bounds. Its four-process search started at 2026-10-11T14:05:06.142899Z.
The unsorted baseline has 104 primary bits, 3,315 variables and 144,040
clauses. The [analytic projection](../../../proofs/P_6_2/output_profile_projection/proof.md)
and [Lean theorem](../../../lean/P_6_2/output_profile_projection/Projection.lean)
prove that every ordinary formula of length at most sixteen produces a
model of this profile. [Exact clause mapping](../../../lean/P_6_2/output_profile_projection/emitter_audit.json)
and the independent formal check above authenticate that implication.

The [sorting addition](../output_profile_row_sorting/injection.md) was added
at 2026-10-11T14:11:13.003004Z after its [complete theorem](../../../lean/P_6_2/output_profile_row_sorting/Sorting.lean),
[independent compilation](../output_profile_row_sorting/formal_verification.json),
and [literal review](../../../lean/P_6_2/output_profile_row_sorting/emitter_audit.json)
passed. It preserves zero and repeated words and moves their entire parity
state blocks together. The sorted profile has 3,471 variables and 144,688
clauses; [exact reconstruction](../output_profile/epoch1_reconstruction.json)
authenticates every ordered original. All four original processes retained
their learning. The same [parity-line addition](../output_profile_parity_lines/injection.md)
was added at 2026-10-11T14:52:38.780625Z, giving 3,471 variables and
183,584 clauses. [Epoch-two reconstruction](../output_profile/epoch2_reconstruction.json)
checks all originals; all four original processes acknowledged it.
The necessary profile is now [satisfiable](../output_profile_witness/result.md).
Its [complete assignment](../output_profile/satisfying_assignment.json) passed
[independent checking](../output_profile/satisfying_witness_verification.json)
against all 183,584 clauses and all 255 actual bounds. The
[typed Lean witness](../../../lean/P_6_2/output_profile_witness/Witness.lean),
[fresh compilation](../output_profile_witness/formal_verification.json), and
[independent binding](../output_profile_witness/agent4_binding.md)
check the displayed actual thirteen rows. The profile portfolio was closed
at 2026-10-11T15:11:44.209094Z after this independent witness verification;
the ordinary tensor portfolio continues. A SAT profile alone gives no
tensor formula. A profile refutation would require independent
[RAM replay](../../../code/P_6_2/profile_stream_verify.py) and the formal
projection before any ordinary rank conclusion.
An [independent sorting review](../../../proofs/P_6_2/output_profile_row_sorting/agent4_review.md)
authenticates both 77-module closures and every comparator block.
The [reconstruction and RAM-checker calibration](../output_profile/reconstruction_calibration.json)
accepts all three profile epochs, rejects eight kinds of changed manifest, and
accepts the valid synthetic proof stream while rejecting four malformed
ones. These implementation checks supply no profile refutation.

An [explicit fixed-output branch](../fixed_output_profile/result.md) uses the
satisfying profile, removes input-tail sorting and fixes one systematic
output-kernel factor gauge. Its 21,268-variable, 326,025-clause CNF was
refuted and independently replayed in RAM. This negative result applies
only to that restricted CNF; it is not an ordinary tensor lower bound or
a complete exclusion of all formulas with that profile. The parent clauses,
exact restrictions, timings, reconstruction and separate checker record
are linked in that result.

A separate [Lean-verified tensor obstruction](../output_profile_witness_tensor_obstruction/result.md)
now excludes every exact shaped formula having that profile's support
counts at masks 48, 88 and 104, independently of tail ordering and factor
gauge. Six actual inverse minors force three first-prefix evaluations to
be one, contradicting their linear relation. Its
[complete theorem](../../../lean/P_6_2/output_profile_witness_tensor_obstruction/Complete.lean),
[87-module audit](../../../lean/P_6_2/output_profile_witness_tensor_obstruction/verification.json),
[independent compilation](../prefix_conditional_output_support/formal_verification.json),
and [formal binding](../../../proofs/P_6_2/output_profile_witness_tensor_obstruction/agent4_formal_binding.md)
give a direct analytic profile exclusion without any CDCL premise. Other
necessary profiles remain possible, so this supplies no global rank bound.

The [prefix-refined profile search](../prefix_refined_output_profile/result.md)
started at 2026-10-11T16:01:51.410203Z. It retains three actual prefix rows
and thirteen tail rows, with 128 consecutive primary bits, 4,236 variables
and 430,961 clauses. Its
[complete forward projection](../../../lean/P_6_2/prefix_refined_output_profile_projection/Complete.lean),
[independent 172-module compilation](../prefix_refined_output_profile_projection/formal_verification.json),
[exact 24-index shift audit](../../../lean/P_6_2/prefix_refined_output_profile_projection/emitter_audit.json),
[independent binding](../../../proofs/P_6_2/prefix_refined_output_profile_projection/agent4_formal_binding.md),
and [exact reconstruction](../prefix_refined_output_profile/epoch0_reconstruction.json)
connect every ordinary formula of length at most sixteen to this separate
necessary instance. It sorts whole tail rows while keeping the prefixes
fixed; zero and repeated rows are allowed. Its checked SAT model is linked
above; the full-product portfolio terminated without a satisfiability conclusion.
A refutation would require separate
[RAM replay](../../../code/P_6_2/prefix_profile_stream_verify.py) and final
formal-scope review before a rank consequence.

## Further candidates and literature scope

The [independent support certificate](../../../proofs/P_6_2/support_averaging_lower_bound/proof.md)
is a candidate lower bound16. Its actual finite minor, incidence and scope
checks must be formalized before that number becomes a repository theorem
or any resulting constraint is used. An [additive strengthening](../../../proofs/P_6_2/three_space_point_count_strengthening/proof.md)
has258explicit point-cap and critical-deficit witnesses, improving sixty
nonevaluation kernel supports to fifteen. It suggests tail distinctness,
but still awaits complete Lean closure. The [all nonzero input-tail argument](../../../proofs/P_6_2/all_nonzero_input_tail_support/proof.md)
extends the point-support constraints to all 63 nonzero actual input words.
The [distinct-output-row argument](../../../proofs/P_6_2/output_profile_distinct_rows/proof.md)
is a further candidate: the necessary thirteen-row profile has at least
eleven distinct nonzero rows. Its finite mask certificate and complete
coding argument require Lean closure before any derived packet is used.
The [stronger twelve-row argument](../../../proofs/P_6_2/output_profile_twelve_distinct_rows/proof.md)
and [independent finite review](../../../proofs/P_6_2/output_profile_twelve_distinct_rows/agent4_review.md)
improve that candidate to twelve distinct nonzero rows; complete formal
coding closure is still pending. The [checked finite foundations](../../../lean/P_6_2/output_profile_distinct_rows/foundation_semantics.md)
cover exact mask facts, actual parity support, word coordinates and adjacent
equality gates, and explicitly leave the generic counting theorem open.
The [generic profile-to-code bridge](../../../proofs/P_6_2/output_profile_code_bridge/proof.md)
constructs the exact weighted compressed code and a surjective syndrome map
with that code as its kernel. The [thirteen-row argument](../../../proofs/P_6_2/output_profile_thirteen_distinct_rows/proof.md)
adds an exhaustive twelve-type exclusion: its
[classification certificate](../../../proofs/P_6_2/output_profile_thirteen_distinct_rows/classification.json)
covers 9,406 normalized mass patterns by 547 representative codes, and its
[finite verifier](../../../proofs/P_6_2/output_profile_thirteen_distinct_rows/verify.py)
binds the actual matrices, inverse minors and
[closed embedding trees](../../../proofs/P_6_2/output_profile_thirteen_distinct_rows/embedding_trees.txt).
This is a complete analytic argument with native finite checks, still
awaiting generic and finite Lean closure. Its
[proposed literal consequences](../../../code/P_6_2/output_profile_thirteen_distinct_rows.py)
have an [exhaustive allocation auditor](../../../code/P_6_2/audit_output_profile_thirteen_distinct_rows.py)
but remain unapproved and have not been added to either search.
The [pair-product independence normalization](../../../proofs/P_6_2/pair_product_independence_normalization/proof.md)
gives an existential normalization to independent rank-one input products
and a rank-five Hankel quotient. This stronger normalization also remains
pending formal verification; the applied packet assumes only rank at most five.
The focused tail-product avoidance and selected-column coordinate refinement
have been approved and applied as documented above.

The [actual graph-code bridge](../../../proofs/P_6_2/prefix_refined_output_code_bridge/proof.md)
has a [complete generic formalization](../../../lean/P_6_2/prefix_refined_output_code_bridge/Complete.lean)
and [independent 119-module compilation](../prefix_refined_output_code_bridge/formal_verification.json).
It retains all thirteen coordinate slots, permits zero and repeated output
rows, and maps an ordinary formula to an output code with an actual
eleven-coordinate contraction graph. Its projection is invertible and
every actual contraction rank is bounded by its codeword's natural weight.
The [finite graph-code obstruction](../../../proofs/P_6_2/prefix_refined_output_code_obstruction/proof.md)
adds an exhaustive thirteen-syndrome cover and failed-embedding trees for
2,431 representative codes, using the
[complete actual-prefix lower-minor table](../../../proofs/P_6_2/complete_prefix_conditional_output_support/certificate.json).
This finite route remains pending complete Lean coverage and tree-checker
closure and is not used as a rank conclusion or production constraint.

The [adversarial mathematical review](../../../proofs/P_6_2/prefix_refined_output_code_obstruction/adversarial_mathematical_review.md)
checks the complete fourteen-family argument, including repeated rows,
coloops and simultaneous symmetry normalization. The
[independent branch-cover replay](../../../proofs/P_6_2/output_graph_branch_cover_verification/agent4_review.md)
accepts all 71,524 direct transports and all 4,435,396 failed-tree nodes.
The [independent raw-domain review](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/agent4_review.md)
checks all 2,731,613 singleton choices using exact cardinalities, strict
ordering and explicit transport or exclusion witnesses. These native
checks remain separate from concrete Lean acceptance.

The [conditional branch-exclusion theorem](../../../lean/P_6_2/output_graph_branch_cover_verification/Tree.lean)
carries exact cached span and stabilizer meanings along an embedding path,
as proved in the [cached-mask argument](../../../proofs/P_6_2/output_graph_branch_cover_verification/cached_masks.md).
The [XOR-mask semantics](../../../lean/P_6_2/output_graph_branch_cover_verification/BitMasks.lean)
and [fiber-mask semantics](../../../lean/P_6_2/output_graph_branch_cover_verification/FiberMasks.lean)
have separate [kernel](../output_graph_branch_cover_verification/bit_masks_formal_verification.json)
and [fiber-kernel](../output_graph_branch_cover_verification/fiber_masks_formal_verification.json)
audits. Acceptance of the full literal family cover, representative
bindings and every concrete branch obligation is still required before
the proposed lower bound seventeen becomes a repository rank theorem.

The [actual common-mask meanings](../../../lean/P_6_2/output_graph_branch_cover_verification/common_mask_semantics.md)
now have [complete finite acceptance](../output_graph_branch_cover_verification/common_base_accepted_formal_verification.json).
They bind all ordinary color, comparison, fixed-point and normalization
masks to the actual eleven-bit functions. All 12,288 cached translations
have [checked actual XOR meanings](../output_graph_branch_cover_verification/color_translation_lift_formal_verification.json).
The [typed-row theorem](../../../lean/P_6_2/output_graph_branch_cover_verification/TypedRows.lean)
and [generic bridge audit](../output_graph_branch_cover_verification/generic_bridge_formal_verification.json)
turn accepted row, descriptor and transition certificates into exclusion
of an actual representative embedding. These are verified components;
the complete finite inputs to that theorem remain pending.

The [unconditional actual mask-system instance](../../../lean/P_6_2/output_graph_branch_cover_verification/concrete_mask_semantics.md)
has a [374-module kernel audit](../output_graph_branch_cover_verification/concrete_masks_formal_verification.json),
including fresh acceptance of all 3,406 pooled dependency identities and
their all-natural getter proof. Its projected depth-zero mask is `{0}`;
actual prefix-span and stabilizer meanings then follow from the separately
required checked edges. The common-table obligations are closed, while
the complete row and syndrome certificates remain pending.

The [complete typed branch corpus](../../../lean/P_6_2/output_graph_branch_cover_verification/typed_row_corpus_semantics.md)
has a [6,487-module literal compilation record](../output_graph_branch_cover_verification/typed_row_corpus_formal_provenance.json).
It binds every original case header and literal part to the frozen export
and retained compiled object. Its 2,431 cases contain 4,435,396 rows and
4,432,965 child edges. This record certifies literal compilation, not the
row predicates, roots, natural weights or an exact rank.

The [literal payload transfer](../../../lean/P_6_2/output_graph_branch_cover_verification/payload_row_semantics.md)
preserves the original row predicate and proves exact coverage of every
in-range index, including partial final blocks. Its
[complete source/object import audit](../output_graph_branch_cover_verification/row_common_formal_verification.json)
also authenticates all 19,956 pooled transitions and all 2,048 fixed-mask
getter equalities. The [bounded row certificate](../output_graph_branch_cover_verification/row_cases_kernel_verification.json)
covers 47 complete cases and 18,397 original rows, with exact block sizes,
dispatch, getter bindings and root states. The
[independent finite binding](../../../proofs/P_6_2/output_graph_branch_cover_verification/agent4_first_row_cases_binding.md)
checks that scope against the full 2,431-case census. Complete remaining-case
acceptance, actual representative weights and the
syndrome cover are still required for the lower bound seventeen.

The [complete descriptor acceptance](../../../lean/P_6_2/output_graph_branch_cover_verification/descriptor_semantics.md)
now covers all 122,816 records and the every-natural-index getter, with an
[independent exact binding](../../../proofs/P_6_2/output_graph_branch_cover_verification/agent4_descriptor_getters_binding.md).
The [unconditional shared-table theorem](../../../lean/P_6_2/output_graph_branch_cover_verification/AcceptedCaseSemantics.lean)
supplies actual `BranchSemantics` to every case lookup; its
[complete mathematical import audit](../output_graph_branch_cover_verification/accepted_case_semantics_formal_verification.json)
closes all shared-mask, descriptor, transition and fixed-map obligations.
The remaining rank inputs are the complete syndrome census, concrete
representative/weight bindings and the remaining branch cases.

The [accepted-case exclusion](../../../lean/P_6_2/output_graph_branch_cover_verification/case_exclusion_semantics.md)
now combines the unconditional shared meanings with the original checked rows
and the bounded depth-zero, zero-span, full-stabilizer root. The concrete
[case-zero theorem](../../../lean/P_6_2/output_graph_branch_cover_verification/Case0000Exclusion.lean)
excludes every necessary linear output graph for its supplied weight function
without remaining branch-certificate hypotheses. Its
[complete import audit](../output_graph_branch_cover_verification/case_exclusion_formal_verification.json)
also accepts the generic exact labelled weight-array transfer. This bounded
result does not discharge the remaining case census or replace the required
actual representative-codeword weight checks.

The [full code-cover composition](../../../proofs/P_6_2/final_code_cover_composition/proof.md)
has a [complete Lean implication](../../../lean/P_6_2/final_code_cover_composition/Complete.lean)
and [semantic correspondence](../../../lean/P_6_2/final_code_cover_composition/semantic.md).
Its [336-source import audit](../final_code_cover_composition/composition_formal_verification.json)
and [independent exact binding](../../../proofs/P_6_2/final_code_cover_composition/agent4_lean_chain_review.md)
check the chain from every original labelled syndrome model through the raw
cover, actual direct maps, actual representative columns, one common slot
permutation and the injective ordered generator in the original kernel.
The final theorem rules out an ordinary formula of length at most sixteen
when supplied with its complete concrete `Certificate`. All finite cover,
address and true-weight graph-exclusion premises are explicit; this generic
implication alone does not supply them or certify the exact rank.

The [complete heavy-shape instance](../../../lean/P_6_2/heavy_syndrome_shape_cover/accepted_stream_semantics.md)
now supplies unconditional `acceptedShapes`. Its ten streams contain all
346,674 records, with exact partial-block sizes and strict ordering across
all 1,349 block boundaries. The
[accepted stream record](../../../lean/P_6_2/heavy_syndrome_shape_cover/accepted_stream_verification.json)
and [independent binding](../../../proofs/P_6_2/heavy_syndrome_shape_cover/agent4_accepted_stream_review.md)
authenticate the numerical and assembly proofs. Exact domain cardinality
and strict ordering prove exhaustive coverage, including the explicitly
empty marked-zero case.

All 2,431 representatives and their compact code addresses have
[complete concrete acceptance](../../../lean/P_6_2/prefix_refined_output_code_obstruction/representative_acceptance_semantics.md),
with a [504-source import audit](../prefix_refined_output_code_obstruction/representative_formal_verification.json)
and [independent source/object binding](../../../proofs/P_6_2/prefix_refined_output_code_obstruction/agent4_representative_kernel_binding.json).
The bounded getter equalities identify the actual literal records; their
checks imply injectivity of the ordered generators and equality of every
saved coefficient weight with the natural weight of its actual codeword.
The [398 coordinate maps](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/coordinate_maps_semantics.md)
also have [complete finite acceptance](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/coordinate_maps_verification.json).
These results supply the corresponding representative, address and
coordinate-map premises of the final certificate.
The [651-source finite-component import audit](../final_code_cover_composition/finite_components_formal_verification.json)
includes the completed heavy and representative getter instances, their
mathematical interfaces, the generic composition and the conditional rank
endpoints. It does not supply the remaining concrete certificate premises.
Its [independent finite-component binding](../../../proofs/P_6_2/final_code_cover_composition/agent4_finite_components_binding.json)
authenticates all 651 source/object pairs, including the 25 fresh checks and
626 retained compilations, and confirms the remaining graph and certificate
hypotheses in the corresponding theorem types.

All 71,524 direct-transport predicates now have
[complete concrete acceptance](../../../lean/P_6_2/output_graph_branch_cover_verification/direct_transport_semantics.md).
The [scoped numerical and assembly audit](../../../lean/P_6_2/output_graph_branch_cover_verification/direct_transport_verification.json)
authenticates 1,333 exact source/object records, including every bounded leaf,
partial final block, fourteen family getters and the total `direct_getter_all`
theorem. The actual witnesses and their original predicates are unchanged.
This closes the concrete direct-transport premise; complete recursive import
authentication and the remaining raw census and graph exclusions are separate.
The [independent direct-transport binding](../../../proofs/P_6_2/output_graph_branch_cover_verification/agent4_direct_transport_kernel_binding.json)
checks all 1,333 accepted source/object pairs and independently confirms every
family interval and partial final block.

The [bounded case joins](../../../lean/P_6_2/output_graph_branch_cover_verification/case_joins_semantics.md)
now exclude all necessary linear graphs for the exact saved weight functions
of cases 0–63 and 128–191. Their
[scoped kernel record](../output_graph_branch_cover_verification/case_joins_kernel_000467_002.json)
also contains 467 exact case-to-representative array/getter bindings. The
[complete import audit](../output_graph_branch_cover_verification/case_joins_formal_000240_000128.json)
authenticates both exclusion groups and the
[240-case row checkpoint](../output_graph_branch_cover_verification/row_cases_kernel_000240.json),
which covers 117,809 original rows. This scope still requires the remaining
cases and the actual natural codeword-weight joins before a rank conclusion.

The [grouped original-predicate acceptance](../../../lean/P_6_2/output_graph_branch_cover_verification/grouped_row_semantics.md)
has a [320-case scoped record](../output_graph_branch_cover_verification/grouped_rows_kernel_000320.json)
for cases 0–255 and 640–703, covering 206,609 original rows and all 3,425
literal blocks. It supplies the actual roots and saved-weight graph exclusions
for this entire scope, reusing accepted identical predicates and checking the
remaining original predicates in the ordinary kernel. All published source
bytes and accepted objects are authenticated, including the explicit
before-compilation immutable import commitments. The complete remaining
case census and final true-weight dispatch are still required.
Its [2,643-source import audit](../output_graph_branch_cover_verification/grouped_rows_formal_000320.json)
authenticates the entire recursive dependency closure against the current
public sources and retained accepted objects.

The [exact loaded-version supplement](../../../lean/P_6_2/output_graph_branch_cover_verification/grouped_loaded_versions.md)
authenticates the 2,638 original imported source/object pairs and preserves
the four historical object versions that differ from the independently
selected current-object closure.

The [complete per-case saved-weight census](../../../lean/P_6_2/output_graph_branch_cover_verification/case_weight_bindings_semantics.md)
has [2,431 accepted array/getter binding compilations](../output_graph_branch_cover_verification/case_weight_bindings_kernel_verification.json).
Each binds all 256 coefficient labels to the original literal representative
weight array. Whole-row acceptance and natural-weight meaning are separate.
The [independent complete weight-census review](../../../proofs/P_6_2/output_graph_branch_cover_verification/agent4_all_case_weights_binding.json)
checks all 622,336 coefficient labels and their exact representative addresses.

The [448-case original-predicate checkpoint](../output_graph_branch_cover_verification/grouped_rows_kernel_000448.json)
adds cases 256–319 and 768–831, for 298,151 original rows in total.
Its [complete 3,199-module dependency audit](../output_graph_branch_cover_verification/grouped_rows_formal_000448.json)
authenticates the expanded recursive source/object closure. The earlier
320-case records and their exact loaded-version commitments remain preserved.

The [additional interval 576–639](../../../lean/P_6_2/output_graph_branch_cover_verification/group009_semantics.md)
has a [64-case scoped compiler audit](../output_graph_branch_cover_verification/grouped_rows_kernel_group009.json)
for all 51,648 original rows, their exact root and parent bindings, and their
fixed saved-weight graph exclusions. Its original imported source/object
commitments are recorded explicitly; actual-getter transport is separate.

The [independent 320-case review](../../../proofs/P_6_2/output_graph_branch_cover_verification/agent4_grouped_rows_000320_binding.json)
authenticates its complete selected closure and original loaded input versions.

The [actual-getter graph dispatch](../../../lean/P_6_2/saved_graph_case_dispatch/semantics.md)
has a [320-case accepted compilation record](../saved_graph_case_dispatch/scoped_verification_000320.json).
Its [complete 2,791-module dependency audit](../saved_graph_case_dispatch/formal_verification_000320.json)
authenticates every accepted source/object pair in the recursive closure.
It excludes all necessary linear graphs for the actual representative getter
at indices 0–255 and 640–703, with coefficient labels unchanged. The remaining
representative cases and complete raw coverage are still required before
the exact ordinary rank can be released.

The [independent actual-getter dispatch review](../../../proofs/P_6_2/saved_graph_case_dispatch/agent4_dispatch_000320_binding.json)
records exact normalized loaded objects, per-compilation input memberships,
and both accepted representative-object versions without equating distinct hashes.

The [448-case actual-getter checkpoint](../../../lean/P_6_2/saved_graph_case_dispatch/checkpoint_000448_semantics.md)
and [accepted compilation record](../saved_graph_case_dispatch/scoped_verification_000448.json)
add the same two intervals to the actual representative getter exclusions.
All coefficient labels remain fixed; the other 1,983 representative indices
and complete raw acceptance remain required.
Its [complete 3,347-module recursive audit](../saved_graph_case_dispatch/formal_verification_000448.json)
and [independent actual-getter binding](../../../proofs/P_6_2/saved_graph_case_dispatch/agent4_dispatch_000448_binding.json)
authenticate the exact selected closure and original loaded input memberships.
The [independent original-row binding](../../../proofs/P_6_2/output_graph_branch_cover_verification/agent4_grouped_rows_000448_binding.json)
separately confirms all 298,151 original rows and fixed case labels.

The [512-index actual-getter checkpoint](../../../lean/P_6_2/saved_graph_case_dispatch/checkpoint_000512_semantics.md)
adds interval 576–639. The original-predicate scope now has a
[3,414-module complete dependency audit](../output_graph_branch_cover_verification/grouped_rows_formal_000512.json).
The separate [actual-getter interval 320–383](../../../lean/P_6_2/saved_graph_case_dispatch/interval_semantics.md)
has an [accepted kernel and exact-input record](../saved_graph_case_dispatch/scoped_verification_group005.json).
Together these actual-getter scopes cover precisely 0–383, 576–703 and
768–831, totaling 576 distinct indices; the remaining intervals are required.
The [independent 512-index getter review](../../../proofs/P_6_2/saved_graph_case_dispatch/agent4_dispatch_000512_binding.json)
binds all 3,562 selected closure pairs and the exact per-compiler choices
among historical and newer loaded object versions. The
[independent original 512-case review](../../../proofs/P_6_2/output_graph_branch_cover_verification/agent4_grouped_rows_000512_binding.json)
confirms all 349,799 original rows. The disjoint 320–383 interval has its
own [independent original-row and actual-getter binding](../../../proofs/P_6_2/saved_graph_case_dispatch/agent4_interval_group005_binding.json).

The [additional actual-getter interval 896–959](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000014_semantics.md)
has an [accepted compilation and exact-input record](../saved_graph_case_dispatch/scoped_verification_group014.json).
Its [original-predicate audit](../output_graph_branch_cover_verification/grouped_rows_kernel_group014.json)
accepts all 85,424 rows. With the preceding disjoint intervals, the actual
getter exclusions now cover 640 distinct representative indices. Complete
coverage of all 2,431 indices remains required for the final certificate.
The [independent interval binding](../../../proofs/P_6_2/saved_graph_case_dispatch/agent4_interval_group014_binding.json)
authenticates both exact compiler objects, all original and actual-getter
input commitments, and every fixed case and coefficient label.

The [additional actual-getter interval 512–575](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000008_semantics.md)
has an [accepted compiler record](../saved_graph_case_dispatch/scoped_verification_group008.json)
backed by all 95,805 [original checked rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group008.json).
Together the published actual-getter proofs cover 704 distinct indices;
the remaining intervals are still required. The
[independent interval review](../../../proofs/P_6_2/saved_graph_case_dispatch/agent4_interval_group008_binding.json)
authenticates both exact graph compiler objects, all original and actual
loaded input pairs, all 95,805 rows, and the unchanged case and weight labels.

The [additional actual-getter interval 704–767](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000011_semantics.md)
has an [accepted compiler and exact-input record](../saved_graph_case_dispatch/scoped_verification_group011.json)
for all 95,644 [original checked rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group011.json).
The published getter exclusions now cover exactly 0–383, 512–831 and 896–959,
totaling 768 distinct indices. Full coverage of all 2,431 indices remains
required. The
[independent interval review](../../../proofs/P_6_2/saved_graph_case_dispatch/agent4_interval_group011_binding.json)
authenticates all exact compiler objects, original rows and actual loaded
source/object pairs for this interval, bringing reviewed getter coverage
to 768 indices.

The [additional actual-getter interval 832–895](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000013_semantics.md)
has an [accepted compiler and exact-input record](../saved_graph_case_dispatch/scoped_verification_group013.json)
for all 99,580 [original checked rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group013.json).
These actual getter exclusions cover exactly 0–383 and 512–959, totaling
832 distinct indices. The remaining 1,599 indices are required for the
complete graph field of the final certificate.

The [next actual-getter interval 960–1023](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000015_semantics.md)
has an [accepted kernel and exact-input record](../saved_graph_case_dispatch/scoped_verification_group015.json)
covering 64 more cases and all 106,112
[original rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group015.json).
It records 1,371 actual loaded project source/object pairs, fixed before
compilation and rechecked afterward. Together these exclusions cover
exactly 0–383 and 512–1023: 896 distinct indices. The remaining 1,535
indices are still required for the complete graph field. The independent
bindings above retain their stated scopes; this record does not extend them.

The [actual-getter interval 448–511](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000007_semantics.md)
has now passed its [kernel and exact-input audit](../saved_graph_case_dispatch/scoped_verification_group007.json).
It uses all 137,969 [original checked rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group007.json)
and binds 1,374 actual loaded project source/object pairs, fixed before
compilation and rechecked afterward. These exclusions cover exactly 0–383
and 448–1023: 960 distinct actual representative indices. The remaining
1,471 indices are required for the complete graph field. Earlier independent
bindings retain their stated scopes; this record does not extend them.

The [actual-getter interval 1280–1343](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000020_semantics.md)
and its [kernel and exact-input record](../saved_graph_case_dispatch/scoped_verification_group020.json)
accept 64 more cases with 77,692 [original rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group020.json)
and 1,351 actual loaded project source/object pairs.
The [actual-getter interval 1792–1855](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000028_semantics.md)
and its [kernel and exact-input record](../saved_graph_case_dispatch/scoped_verification_split_group028.json)
accept another 64 cases by the exact union of eight disjoint original-case
pieces. Its [complete piece audit](../output_graph_branch_cover_verification/split_group028_kernel_verification.json)
binds all 180,256 original rows; the getter compiler binds 1,386 actual loaded
project pairs. All predicates and coefficient labels remain unchanged.
Together these exclusions cover exactly 0–383, 448–1023, 1280–1343 and
1792–1855: 1,088 distinct actual indices, with 1,343 still required for the
complete graph field. These interval records retain their scoped acceptance
and do not claim a complete recursive dependency audit.

The [actual-getter interval 384–447](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000006_semantics.md)
and its [kernel and exact-input record](../saved_graph_case_dispatch/scoped_verification_group006.json)
accept all 151,649 [original rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group006.json)
and bind 1,384 actual loaded project source/object pairs.
The [actual-getter interval 1216–1279](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000019_semantics.md)
and its [kernel and exact-input record](../saved_graph_case_dispatch/scoped_verification_group019.json)
accept all 91,820 [original rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group019.json)
and bind 1,360 actual loaded project pairs. These additions extend accepted
getter coverage to exactly 0–1023, 1216–1343 and 1792–1855: 1,216 indices.

The [actual-getter interval 2048–2111](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000032_semantics.md)
has an [accepted compiler and exact-input record](../saved_graph_case_dispatch/scoped_verification_split_group032.json)
for all 143,162 [original rows in eight disjoint pieces](../output_graph_branch_cover_verification/split_group032_kernel_verification.json),
with 1,390 actual loaded project pairs.
The [final actual-getter interval 2368–2430](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000037_semantics.md)
has an [accepted compiler and exact-input record](../saved_graph_case_dispatch/scoped_verification_group037.json)
for its 63 cases and all 22,605 [original rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group037.json),
with 1,325 actual loaded project pairs. The complete accepted getter scope
is exactly 0–1023, 1216–1343, 1792–1855, 2048–2111 and 2368–2430:
1,343 of 2,431 indices. The remaining 1,088 indices and the complete
recursive dependency audit are still required for the global graph field.
Every interval retains the original predicates and coefficient labels;
earlier independent bindings retain their stated scopes.

The [actual-getter interval 1088–1151](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000017_semantics.md)
now has an [accepted compiler and exact-input record](../saved_graph_case_dispatch/scoped_verification_group017.json)
for all 122,774 [original rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group017.json)
and 1,378 actual loaded project source/object pairs. Accepted graph exclusions
therefore cover exactly 0–1023, 1088–1151, 1216–1343, 1792–1855,
2048–2111 and 2368–2430: 1,407 of 2,431 indices. The remaining 1,024
indices and the complete recursive dependency audit are required for the
unconditional global graph field. This scoped result retains the original
predicates and fixed coefficient labels.

The additional actual-getter intervals below have accepted standalone
correspondences and exact compiler input records.

| Actual indices | Original checked rows | Actual loaded project pairs | Evidence |
| --- | --- | --- | --- |
| 1024–1087 | 172,000 | 1,400 | [Correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000016_semantics.md), [actual compiler](../saved_graph_case_dispatch/scoped_verification_group016.json), [original rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group016.json) |
| 1152–1215 | 120,132 | 1,376 | [Correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000018_semantics.md), [actual compiler](../saved_graph_case_dispatch/scoped_verification_group018.json), [original rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group018.json) |
| 1344–1407 | 78,428 | 1,351 | [Correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000021_semantics.md), [actual compiler](../saved_graph_case_dispatch/scoped_verification_group021.json), [original rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group021.json) |
| 1408–1471 | 133,512 | 1,383 | [Correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000022_semantics.md), [actual compiler](../saved_graph_case_dispatch/scoped_verification_split_group022.json), [original rows](../output_graph_branch_cover_verification/split_group022_kernel_verification.json) |
| 1472–1535 | 72,164 | 1,346 | [Correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000023_semantics.md), [actual compiler](../saved_graph_case_dispatch/scoped_verification_group023.json), [original rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group023.json) |
| 1536–1599 | 314,652 | 1,473 | [Correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000024_semantics.md), [actual compiler](../saved_graph_case_dispatch/scoped_verification_split_group024.json), [original rows](../output_graph_branch_cover_verification/split_group024_kernel_verification.json) |
| 1600–1663 | 666,830 | 1,643 | [Correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000025_semantics.md), [actual compiler](../saved_graph_case_dispatch/scoped_verification_split_group025.json), [original rows](../output_graph_branch_cover_verification/split_group025_kernel_verification.json) |
| 1664–1727 | 79,608 | 1,335 | [Correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000026_semantics.md), [actual compiler](../saved_graph_case_dispatch/scoped_verification_group026.json), [original rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group026.json) |
| 1728–1791 | 262,272 | 1,427 | [Correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000027_semantics.md), [actual compiler](../saved_graph_case_dispatch/scoped_verification_split_group027.json), [original rows](../output_graph_branch_cover_verification/split_group027_kernel_verification.json) |
| 1856–1919 | 270,924 | 1,434 | [Correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000029_semantics.md), [actual compiler](../saved_graph_case_dispatch/scoped_verification_split_group029.json), [original rows](../output_graph_branch_cover_verification/split_group029_kernel_verification.json) |
| 1920–1983 | 58,976 | 1,345 | [Correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000030_semantics.md), [actual compiler](../saved_graph_case_dispatch/scoped_verification_group030.json), [original rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group030.json) |
| 1984–2047 | 73,016 | 1,354 | [Correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000031_semantics.md), [actual compiler](../saved_graph_case_dispatch/scoped_verification_split_group031.json), [original rows](../output_graph_branch_cover_verification/split_group031_kernel_verification.json) |
| 2112–2175 | 33,056 | 1,335 | [Correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000033_semantics.md), [actual compiler](../saved_graph_case_dispatch/scoped_verification_group033.json), [original rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group033.json) |
| 2176–2239 | 48,992 | 1,344 | [Correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000034_semantics.md), [actual compiler](../saved_graph_case_dispatch/scoped_verification_group034.json), [original rows](../output_graph_branch_cover_verification/grouped_rows_kernel_group034.json) |
| 2240–2303 | 140,408 | 1,395 | [Correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000035_semantics.md), [actual compiler](../saved_graph_case_dispatch/scoped_verification_split_group035.json), [original rows](../output_graph_branch_cover_verification/split_group035_kernel_verification.json) |
| 2304–2367 | 67,592 | 1,358 | [Correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/interval_000036_semantics.md), [actual compiler](../saved_graph_case_dispatch/scoped_verification_split_group036.json), [original rows](../output_graph_branch_cover_verification/split_group036_kernel_verification.json) |

The getter exclusions documented here cover exactly 0–2430:
2,431 of 2,431 indices. The [assembled global theorem](../../../lean/P_6_2/saved_graph_case_dispatch/Actual.lean)
supplies all 38 interval premises and proves `SavedGraphsExcluded` without a
certificate or finite-acceptance hypothesis. Its [accepted kernel record](../saved_graph_case_dispatch/complete_actual_graphs_verification.json)
binds all 12,562 project imports to their exact pre-compilation source/object
versions. The printed axioms are limited to `propext`, `Classical.choice` and
`Quot.sound`. The [complete authenticated dependency audit](../saved_graph_case_dispatch/complete_actual_graphs_selected_closure_verification.json)
closes all 12,563 exact source/object pairs, including the global theorem,
through original successful compiler records and physical hash checks. Its
records are authenticated reuse, with zero new mathematical compilations.
The [standalone semantic correspondence](../../../lean/P_6_2/saved_graph_case_dispatch/actual_semantics.md)
explains the exact interval union and fixed coefficient labels. The
[independent original-producer bindings](../../../proofs/P_6_2/saved_graph_case_dispatch/agent4_actual_consumed_producer_bindings.json)
and [complete actual-consumer receipt](../../../proofs/P_6_2/saved_graph_case_dispatch/agent4_complete_graph_consumed_inputs.json)
separately authenticate every one of the 12,562 imported versions. The
[complete independent graph binding](../../../proofs/P_6_2/saved_graph_case_dispatch/agent4_complete_graph_binding.json)
and [mathematical review](../../../proofs/P_6_2/saved_graph_case_dispatch/agent4_complete_graph_review.md)
close this component, including all 12,563 selected dependency pairs and exact
original compiler records. Independent rank binding and the unconditional
rank endpoints remain release obligations.

The [concrete certificate constructor](../../../lean/P_6_2/final_code_cover_composition/concrete_finite_fields_semantics.md)
has a [complete 2,035-module integration audit](../final_code_cover_composition/concrete_finite_integration_formal_verification.md).
It closes the heavy-shape, coordinate-map, direct-transport, representative,
address and natural-weight fields. Its only remaining mathematical inputs
are complete original raw-stream acceptance and exclusion of every actual
saved-weight graph. The [independent transport review](../../../proofs/P_6_2/final_code_cover_composition/agent4_transport_swap_binding.json)
separately authenticates all 2,032 transport/evaluator dependencies, preserving
both accepted historical and current coordinate-map object versions.
The [independent constructor review](../../../proofs/P_6_2/final_code_cover_composition/agent4_concrete_finite_integration_binding.json)
confirms the same two remaining mathematical inputs.

The [partial raw numerical census](../output_graph_raw_syndrome_cover_verification/numerical_verification_000137.md)
has [274 accepted literal-data and numerical compilation records](../output_graph_raw_syndrome_cover_verification/numerical_verification_000137.json).
These verify the original `blockCheck` conclusions for 1,114,343 actual raw
records in 137 parts, including the complete 231-record family 13.
This scope preserves exact original predicates and partial-block sizes;
complete acceptance of all fourteen frames and their dependency closure
remain separate obligations.

The [complete raw numerical census](../output_graph_raw_syndrome_cover_verification/numerical_verification.md)
now authenticates all 2,731,613 original records in every one of the fourteen
families: 344 distinct parts and 688 accepted literal-data/numerical
source-object pairs. The selected parts match every exact family length,
including partial final parts, and preserve the original `blockCheck`
conclusions and first accepted versions consumed by stream assembly.
The complete fourteen-family `AcceptedFrame` assembly and its actual
expected-length getter remain separate obligations. The
[independent complete numerical binding](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/agent4_complete_numerical_binding.json)
authenticates all 688 selected pairs and immutable copies, every original
block predicate, all 10,677 blocks and 10,663 strict consecutive boundaries,
while preserving all 508 previously published commitments.

The additive [152-part raw numerical scope](../output_graph_raw_syndrome_cover_verification/numerical_verification_000152.md)
records 304 accepted literal and numerical modules for 1,237,223 actual rows,
preserving the earlier commitments. The [normalized raw join audit](../output_graph_raw_syndrome_cover_verification/raw_stream_join_normalized_002.md)
authenticates 307 accepted structural records, including 151 part joins and
the complete actual expected-length adapter for family 13, while explicitly
distinguishing original and fresh first-part object versions.
The [complete family-13 dependency audit](../output_graph_raw_syndrome_cover_verification/family13_formal_verification.md)
authenticates all 176 sources supporting the actual 231-record `AcceptedFrame`.
Its [independent binding](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/agent4_family13_binding.json)
checks the unchanged predicates, exact partial size, strict stream order and
natural address. This closes family 13 only; the other thirteen are required.

The [254-part raw numerical checkpoint](../output_graph_raw_syndrome_cover_verification/numerical_verification_000254.md)
authenticates 508 exact literal/numerical source-object pairs and 1,996,730
actual records, including every record in families 1–13. Complete fourteen-frame
structural acceptance remains a separate requirement. The additive
[accepted join scope](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/raw_stream_join_verification_003.json)
and [normalized reuse provenance](../output_graph_raw_syndrome_cover_verification/raw_stream_join_normalized_003.md)
include the complete stream assemblies for families 2 and 6, preserving all
earlier source and object commitments.

The [additional accepted raw join scope](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/raw_stream_join_verification_004.json)
authenticates fifty more structural sources, including twenty-four part joins
and the complete 657,800-record family-1 stream. The
[normalized source/object provenance](../output_graph_raw_syndrome_cover_verification/raw_stream_join_normalized_004.md)
records the same fifty accepted pairs for authenticated reuse. Its
[semantic correspondence](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/raw_stream_join_semantics_004.md)
preserves the original predicates, partial sizes, stream order and natural
record addresses. Together the published structural scopes close families
1, 2, 6 and 13; all fourteen actual streams and the global expected-length
getter remain required. Their
[complete 598-source recursive dependency audit](../output_graph_raw_syndrome_cover_verification/four_families_formal_verification.md)
authenticates the exhaustive `AcceptedFrame` joins for all 835,691 records
in these four families. It preserves the exact accepted object versions;
the other ten families and the global expected-length getter remain required.
The [independent four-family binding](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/agent4_four_families_binding.json)
checks all 598 selected pairs, exact structural input commitments, and
unchanged predicates, lengths, natural addresses and exhaustive cardinality.

The [additional structural join provenance](../output_graph_raw_syndrome_cover_verification/raw_stream_join_normalized_005.md)
authenticates another 79 accepted sources, including 39 more family-0 part
joins. This extends accepted part assembly and preserves all earlier
commitments; it asserts no additional complete family or global stream.

The [next accepted structural scope](../output_graph_raw_syndrome_cover_verification/raw_stream_join_normalized_006.md)
authenticates 37 more sources and completes families 4, 5, 7, 8, 11 and 12.
Together the published structural scopes now provide complete accepted
streams for ten families, containing 852,329 original records. Families
0, 3, 9 and 10 and the global actual expected-length getter are still required.

The [following accepted stream scope](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/raw_stream_join_verification_007.json)
adds thirty accepted structural sources and completes family 3 (33,649
records) and family 10 (53,130 records). Twelve complete raw streams are
therefore published, covering 939,108 records. Families 0 and 9 and the
global actual expected-length getter remain required. The
[normalized accepted-source provenance](../output_graph_raw_syndrome_cover_verification/raw_stream_join_normalized_007.md)
records all thirty corresponding successful structural compilations and
their exact loaded project input commitments.

The [next stream assembly scope](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/raw_stream_join_verification_008.json)
authenticates 59 further structural sources and completes the 230,230-record
family 9. Together the published scopes provide complete accepted streams
for all thirteen families 1–13, containing 1,169,338 records. The
[semantic correspondence](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/raw_stream_join_semantics_008.md)
preserves the original record predicates, block sizes, boundaries and order.
Family 0 and the global actual expected-length getter remain required;
this scope does not establish the unconditional lower bound.
Its [normalized accepted-source provenance](../output_graph_raw_syndrome_cover_verification/raw_stream_join_normalized_008.md)
records all 59 successful structural compilations and their exact loaded
source and object commitments.

The [additional part-assembly scope](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/raw_stream_join_verification_009.json)
authenticates 52 further sources, including the accepted family-0 part
joins 146–171. Its
[semantic correspondence](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/raw_stream_join_semantics_009.md)
preserves the original tests, addresses and ordering. It extends part
assembly without asserting the full family or global getter.
The [normalized provenance](../output_graph_raw_syndrome_cover_verification/raw_stream_join_normalized_009.md)
binds all 52 successful compiler records to the exact accepted source and
object versions and their before/after input commitments.

The [final raw assembly scope](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/raw_stream_join_verification_010.json)
accepts 41 further structural sources: the remaining nineteen part joins,
family 0, the fourteen-family dispatcher, and the actual expected-length
getter. All fourteen streams now cover the complete 2,731,613 original
records in 344 parts. The [global semantic correspondence](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/raw_stream_global_semantics.md)
explains why `expected_frame_raw_accepted` supplies exactly the concrete
constructor's `RawStreamAccepted expectedFrameRawGet` field with no finite
verification hypothesis, preserving every original predicate and each
natural record address `i.val`.
The [normalized final provenance](../output_graph_raw_syndrome_cover_verification/raw_stream_join_normalized_010.md)
authenticates all 41 accepted records and the exact 1,573 distinct loaded
project object versions. The complete public dependency audit and independent
whole-consumer binding remain separate requirements. Acceptance of this
raw field does not by itself establish the tensor-rank lower bound.

The [complete raw getter dependency audit](../output_graph_raw_syndrome_cover_verification/complete_raw_getter_formal_verification.json)
now authenticates all 1,574 public project source/object records supporting
both global modules, every one of the fourteen accepted families, and all
2,731,613 original records. All records were resolved through authenticated
reuse of successful kernel compilations and copied into a new immutable
object root; none required a new compilation.
The [complete getter correspondence](../output_graph_raw_syndrome_cover_verification/complete_raw_getter_formal_verification.md)
identifies this unconditional endpoint with `RawStreamAccepted expectedFrameRawGet`.
The [historical object-version supplement](../output_graph_raw_syndrome_cover_verification/raw_historical_object_versions.md)
retains three original accepted versions whose commands lacked original
before-import manifests, alongside the separately manifested rechecks and
later exact consumer commitments. The selected closure objects and the
historical consumed objects remain explicitly distinguished. The complete
independent consumer/selected-object binding is a separate review; the global
graph exclusions and final rank composition remain required.

The [independent complete raw binding](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/agent4_complete_raw_binding.json)
and [semantic review](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/agent4_complete_raw_review.md)
now authenticate all fourteen frames, 344 parts, 2,731,613 records, and all
1,574 selected public dependency source/object pairs. The
[independent actual-consumer check](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/agent4_complete_raw_consumed_inputs.json)
rehashes both global modules and their 1,572/1,573 actual inputs. All 688
consumed numerical pairs equal the frozen complete numerical binding. The
three historical consumed-versus-selected object differences and their
original manifest limitations are recorded individually. The provided
[full binding checker](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/bind_complete_raw_getter.py)
checks the selected regular copies, exact public producer records and entire
dependency membership. This completes the independently reviewed raw-stream
field; complete graph exclusion and final unconditional rank certification
remain required.

The [complete interval composition](../../../lean/P_6_2/saved_graph_case_dispatch/generic_interval_semantics.md)
has an [accepted kernel audit with 2,727 exact loaded project inputs](../saved_graph_case_dispatch/generic_interval_composition_verification.json).
It proves that exclusions for all 38 intervals imply exactly the concrete
constructor's `FinalCodeCover.SavedGraphsExcluded` field. All interval premises
are explicit, including the final 63-index interval; this arithmetic helper
does not assert acceptance of any unfinished graph case.
The [independent interval-helper review](../../../proofs/P_6_2/saved_graph_case_dispatch/agent4_generic_interval_binding.json)
authenticates its exact loaded pairs and all 38 explicit premises.

The [disjoint-piece proof](../../../proofs/P_6_2/saved_graph_case_dispatch/split_intervals.md)
shows that the same original case exclusions, divided into eight disjoint
pieces, imply the same whole-interval premise. Every predicate and weight
label is retained; the last piece of the final interval has seven cases.
The argument itself asserts no additional finite acceptance.

The [exact recursive prefix-span evaluator](../../../lean/P_6_2/output_graph_branch_cover_verification/recursive_span_evaluator_semantics.md)
and [independent equality review](../../../proofs/P_6_2/output_graph_branch_cover_verification/agent4_recursive_span_binding.json)
prove universal equality with the original row and block predicates. This
helper adds no tensor constraint and accepts no additional finite cases.

The [conditional rank endpoints](../../../lean/P_6_2/rank_17_certification/conditional_semantics.md)
also have a [complete import audit](../rank_17_certification/conditional_formal_verification.json).
They explicitly connect the code-cover contradiction to every arbitrary
ordinary coefficient formula and every genuine full-polynomial formula,
including length zero, through zero-padding and coefficient-polynomial
equivalence. The verified upper witness supplies the existential seventeen-term
formula. Each lower-bound and exact-rank specification still takes the complete
concrete certificate as an argument; its final instantiation remains required.
The [independent endpoint review](../../../proofs/P_6_2/rank_17_certification/agent4_conditional_endpoint_review.md)
binds all 338 imported sources and objects, checks the seventeen-term witness
against all 396 coefficients, and confirms that each endpoint retains its
explicit certificate argument.

[Wang's ordinary-target notes](../../../references/P_6_2/wang_2026/notes.md),
[the retained licensed2012paper](../../../references/P_6_2/barbulescu_detrey_estibals_zimmermann_2012/notes.md),
and [Montgomery attribution notes](../../../references/P_6_2/montgomery_2005/notes.md)
give primary-source statements, witness provenance and redistribution limits.
Symmetric upper constructions provide ordinary upper bounds; symmetric-only
searches do not exclude asymmetric ordinary sixteen-term formulas. Every
outside result used for correctness must have an in-repository Lean proof.

The preceding [C_6(2)](../../C_6_2/SUMMARY.md), [T_6(2)](../../T_6_2/SUMMARY.md)
and [P_6(3)](../../P_6_3/SUMMARY.md) ranks are already certified. README remains
at3/30 until a new exact rank is fully verified.
