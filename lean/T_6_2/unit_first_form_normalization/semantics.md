# Selected first form and tail-only sorting for the ordinary T6 search

**Status: CHECKED.** `Unit.lean`, `TailSorting.lean`, and `Normalization.lean`
passed Lean 4.34.1 with mathlib revision
`d13f23b723b8a846827a245b89c10fc7d3f11612`. Their successful unchanged-source
and compiled-object bindings are in [verification.json](verification.json).
Concluding axiom audits contain only standard `propext`, `Classical.choice`,
and `Quot.sound`, with no custom axiom, `sorry`, or native decision oracle.
The matching analytic argument and explicit normalization table are in
`proofs/T_6_2/unit_first_form_normalization`.

## Exact completeness statement

For every ordinary thirteen-term formula for the actual multiplication in
F2[x]/(x^6), there exists another thirteen-term formula with independent
input families and outputs satisfying all these conditions:

* The selected whole summand is at index zero, with first form mask 32.
* Its second form has constant coefficient one.
* Its output vector is nonzero.
* First-form masks at positions 1,...,12 are nondecreasing as unsigned six-bit
  integers. Repeated masks are permitted.

`NormalizedPacket.packet_preserves_solution` additionally supplies the exact
Boolean literal meanings and an auxiliary extension for every one of the
eleven adjacent tail comparators. This is an existence normalization. It
does not assert that every originally labeled formula already satisfies the
new clauses. Together with the unchanged base coefficient equations, it
preserves existence of an ordinary rank-at-most-thirteen formula. Zero
summands allow shorter formulas to be padded to thirteen slots.

The first and second input factors are never identified. The selected term
is excluded from every sorting comparison: there is no comparison between
positions zero and one or between the selected first mask and any tail mask.
The transformed selected output is not required to have top coefficient one.

## Genuine algebra transport

The imported [quotient formalization](../encoding_semantics/semantics.md)
proves the actual object `AdjoinRoot (X^6)` and its coefficient table
T(i,j,k)=[i+j=k], with no cyclic reduction. `selected_product_one` applies the
actual coefficient identity x^5*1=x^5. A sum equal to one has a summand whose
three scalar factors are all one. The finite field fact `product_one_iff`
therefore selects s with u_s(5)=v_s(0)=w_s(5)=1. The remaining terms may be
zero or repeated.

`mask` reads a `Fin 64` word as six actual `ZMod 2` coefficients.
`masks_surjective` proves exhaustive representation of every actual field
vector; `mask_injective` proves uniqueness. `chooseMask_correct` and
`chooseMask_mask` connect arbitrary vectors with their unique unsigned masks.
Every selected first covector has top bit one, so `mask_top_active` places it
in one of the thirty-two table rows indexed by h, with first mask h+32.

In each row z is the reversed first coefficient vector and u is its inverse
in the truncated algebra. `inverse_product` checks the thirty-two actual
products z*u=1, one bounded kernel reduction per row. `normalize_covector`
checks the actual transpose multiplication matrix sends the selected
covector to mask 32. Its finite statement is equality of the complete six
field coefficients, not a sample of input values.

The large finite tensor-isotopy enumeration is unnecessary. The proved
coordinate equivalence transports genuine quotient associativity,
commutativity and identity into `product_assoc`, `product_comm` and
`product_one_left`. From z*u=1 these imply

    z * ((u*a)*b) = a*b

for every pair of actual coordinate vectors. `normalization_on_inputs`
states this identity, and `normalization_tensor_identity` specializes it to
basis inputs to obtain exactly the coefficient identity needed by
`transport_first`. The matrix inverse identities also follow symbolically
by their action on all vectors. No published rank theorem, external
polynomial algorithm, or cyclic CRT premise is used.

`transport_first` proves the transformed ordinary coefficients directly:
precompose every first covector by multiplication by u, leave every second
covector unchanged, and multiply every output by z. The selected first
covector becomes mask 32. Its second constant coefficient remains one.
The selected output remains nonzero because multiplication by z has the
proved inverse multiplication by u. A whole-term permutation
`Equiv.swap 0 s` moves precisely this matching triple to index zero.
`exact_reindexed` proves the finite coefficient sums are unchanged.

## Sorting only the remaining whole triples

`TailSorting.sort_tail` uses an arbitrary key on actual first vectors. It
sorts the list of twelve complete triples with a proved merge-sort
permutation, proves all coefficient sums invariant under that permutation,
and reconstructs a `Fin 13` family with `Fin.cases`. The complete first triple
is retained unchanged. Instantiating the key with `chooseMask(...).val`
gives the actual unsigned ordering used by the solver. Nothing independently
sorts the second covectors or the outputs.

`normalized_sorted_vectors` combines that result with the genuine unit
transport. `normalized_sorted_masks` then encodes all three complete field
families by their unique six-bit words, preserving every coefficient equation.

## Exact Boolean packet

`fixedFirst_exact` checks that the conjunction of five negated low bits and
the positive top bit accepts exactly word 32. `beta_bit_exact` identifies
the selected second constant coefficient one with its positive bit-zero
literal. `nonzeroClause_exact` identifies the six-bit output disjunction
with an actual nonzero output vector. These finite statements cover every
word, so the eight selected clauses omit no normalized formula.

The imported `TanukiC62.Comparator.comparator_exact` is a frozen,
target-independent six-bit Boolean lemma. It supplies nine auxiliaries and
the exact thirty-eight clauses for each unsigned adjacent comparison. Its
only import is the generic AND/XOR gate proof; no cyclic tensor theorem
is imported by `Normalization.lean`. The full packet theorem constructs
eleven such extensions for positions 1→2,...,11→12. Thus the packet contains
99 fresh comparator variables and 8+11*38=426 clauses.

Lean proves mathematical completeness, exact selected-literal meanings,
and comparator extension. Numeric allocation and emitted CNF bookkeeping
remain a separately reviewed/calibrated implementation link. The public
audit includes only successful current source/object bindings; earlier
failed scratch elaborations provide no proof and remain private history.
