# Independent release review of alternating-output coupling

The [joint ordinary-bound endpoint](../../../lean/T_7_2/alternating_output_coupling/Packet.lean)
and exact [literal certificate](packet_literal_certificate.json) match the
actual ordinary T7 tensor. The [immutable binding](agent4_packet_binding.json)
and [read-only release checker](verify_coupling_bindings.py) authenticate the
closed universal proof, all ordered clauses, original compiler objects,
and the separate clean [Root gate](../../../results/T_7_2/rank17/coupling_formal_verification.json).
The packet adds 293 flags, 15,643 clauses and 119,430 literals, taking
the variable allocation from 12,352 to 12,645. It proves a necessary
condition, with no new full T7 rank or solver conclusion.

The [frozen native review](agent4_native_review.md) separately checks
the actual matrices and complete numeric packet. The genuine residual
has dimensions `6 x 6 x 7`, including degree six. Its seven odd-output
contractions use actual masks `2,8,10,32,34,40,42` and have exact ranks
`2,4,4,6,6,6,6`. `actual_slice_lower` in `Slices.lean` uses the retained actual
inverse minors; `actual_slice_factor` supplies explicit column-width
factorizations for the matching upper bounds. All quadratic evaluations
vanish by finite kernel evaluation over the actual six-coordinate field.
This proof never silently substitutes the six-output truncated tensor.

`alternating_equal_factor_strict` in `RankTight.lean` is a generic linear-algebra
proof. Rank-tightness makes the active first-factor columns independent.
Their left inverse supplies an input that evaluates one on one chosen
column and zero on the others. If that term has equal first and second
six-coordinate factors, its quadratic contribution is one, contradicting
alternation. The two input families are independently quantified;
their equality is a term-specific trigger, rather than a hypothesis
on the entire formula. Zero and repeated factors are permitted before
tightness, which itself forces the relevant independence.

`active_factorization` in `Slices.lean` contracts an exact arbitrary-length
residual formula and restricts its summand index type to the actual
output-active terms. It yields rank plus one active term when the exact
equal-factor trigger holds, and the ordinary rank bound otherwise.
`summed_coupling` in `Counting.lean` sums these inequalities for the same formula.
Every nonzero odd-output word activates exactly four of the seven
queries, and the rank sum is 34. Any trigger term activates four query
triggers, giving `4U≥38`; all seven triggers give `4U≥41`. Thus the odd
union support `U` is at least nine always, at least ten under any
trigger, and at least eleven under all seven. All seven-bit output words
are included. There is no outside rank, orbit census, additivity, or
native-computation axiom premise.

`PrimitiveGates` proves the precise XNOR, finite-list AND and finite-list
OR meanings; the unchanged baseline gate library proves XOR and
two-input AND. `gates_sound` in `Gates.lean` identifies every auxiliary with its
actual truth value, and `gates_extension` constructs all values without
changing a primary or prior auxiliary. Equality tests compare all six
residual input bits. The four new parities are exactly output masks
`10,34,40,42`; the triple parity depends on the already defined mask-ten
flag. Seven equal-active tests, seven existential triggers, fifteen odd
output OR flags, and the trigger OR complete the 293-variable acyclic
extension. Equality triggers retain their own meaning and are not
reinterpreted as inverse-pairing-zero triggers.

`trigger_words_exact` in `Bounds.lean` connects those finite flags to the universal
residual triggers. `clauses_iff_counts` gives the exact three cardinality
families: every seven-tail subset positive; every six-tail subset
guarded by negative trigger OR; every five-tail subset guarded by all
seven negative query-trigger flags. The independent numeric checker
reconstructs all 1,200 definition clauses and every lexicographic
cardinality clause, including signs, variable indices and order. It
compares the original unapproved candidate with the pure nine-field
certificate and its canonical mathematical hash. Native flag models
corroborate only this auxiliary extension; they are not tensor formulas
or SAT witnesses.

`coupling_same_final_formula_extension` in `Packet.lean` constructs one common
normalized seventeen-slot formula, fourteen comparator auxiliaries,
the original coefficient circuit, unchanged sixty small-output flags,
and the coupling auxiliaries. Its statement explicitly retains shape,
projected-output triplets, all nineteen monomial families, masks-four-to-
seven input caps, high input tail caps, the old output union, low input
caps, and both input unions. All old predicates use that same formula
and the same previous output flags. `ordinary_bound_iff_coupling_packet`
covers every natural original length at most seventeen through the
accepted zero-padding theorem. Its reverse direction uses the unchanged
original circuit soundness. `original_circuit_genuine` identifies that
bilinear map with multiplication in the actual quotient algebra.

The decisive Root scope checks all 160 recursive project sources,
freshly compiling the seven coupling modules and copying exactly the
153 source/object versions of the previously approved packet-nine
scope. The independent audit rehashes actual original accepted objects,
reuse copies, unique before-command manifests, imported source/object
tuples, and after-command stability. All 160 original before manifests,
3,793 import tuples and 4,394 printed standard-axiom reports pass. All
seven new object bytes physically equal the original accepted versions.
Source hashes are never substituted for object comparisons.

The original Agent3 joint scope remains an honest historical receipt:
160 sources, one fresh Packet check, 159 reuses, and 157 actual before
manifests. Its three older T6 quotient, contraction and square-zero
pencil producers lack before-command schema. The clean Root scope
selects different already accepted object versions with actual before
manifests for those three dependencies; their actual hashes are
compared separately and differ. No later manifest is attributed to an
earlier command. All six original coupling component scopes separately
have complete before-command provenance. The clean Root scope supplies
the decisive physical binding, while every historical source and audit
remains unchanged.

Run the release checker with `python -B` from the repository root. Its
optional `--candidate` authenticates the exact original unapproved
candidate bytes; the public-only mode uses the immutable public numeric
certificate. The checker performs no compilation, solver execution,
proof replay, or production insertion. Root owns approval and actual
process acknowledgments separately.
