# Canonical socle term and H5 tail

**Status: CHECKED.** The three sources [Core.lean](Core.lean),
[TailPreserving.lean](TailPreserving.lean), and [Packet.lean](Packet.lean) are
checked with Lean4.34.1 and pinned mathlib revision
`d13f23b723b8a846827a245b89c10fc7d3f11612`. Current unchanged-source and
object hashes, commands, timestamps, and axiom output are recorded in
[verification.json](verification.json). No custom axiom, `sorry`, native
decision oracle, or reported restriction-rank bound is used. Printed closed
theorems depend only on standard `propext`, `Classical.choice`, and `Quot.sound`.
The independently reviewed analytical proof is
[proof.md](../../../proofs/T_6_2/canonical_socle_normalization/proof.md).

This is an existence-preserving normalization for ordinary length13 formulas
for actual multiplication in F2[x]/(x^6). The checked earlier unit normalization
first supplies a whole selected term with first form mask32, meaning it reads
only the coefficient of x^5. `canonical_exact` then replaces the selected
term by the explicit triple (first form32, second form1, output vector32), and
sets coefficient5 of every other first form to zero. The second covectors and
outputs of the other twelve terms are retained independently.

For first input basis powers0,...,4, the selected first form is zero. Thus
the original twelve tail terms already supply every required coefficient;
removing their unused first coefficient5 changes none of those equations.
For first input x^5, all modified tail terms vanish, and the new selected
term supplies exactly x^5 times1 = x^5, with all other second/output basis
coefficients zero. `socle_slice` checks that this rank-one slice is exactly
the genuine truncated multiplication tensor. `canonical_exact` proves all
coefficients symbolically by those two cases. This operation need not preserve
individual original rank-one terms or the old labeling's auxiliary assignment;
it constructs a new exact ordinary formula. Zero/repeated terms and arbitrary
independent input forms are allowed.

The new tail may have a different order after its high bits are removed.
`sort_tail_preserving` sorts complete first/second/output triples, fixes
index0 exactly, and preserves any specified predicate on every tail triple.
Its coefficient proof uses the actual whole-list permutation and invariance
of field sums. Its predicate proof uses membership in the permuted list.
`existence_sorted` applies it to the predicate that first coefficient5 is
zero, with unsigned first-mask order. No input equality or distinct-term
assumption is added. `existence_masks` uses the checked exhaustive64-mask
representation of every actual field covector/vector, and proves exact
canonical masks, every tail high bit false, and the full tail order.

The reviewed generator `code/T_6_2/constraints.py::socle_split_packet` adds
exactly23 primary unit clauses: the five unused bits1,...,5 of second mask0
are false; output mask0 bits0,...,4 are false and bit5 true; and all twelve
tail first-mask bits5 are false. Its existing prerequisites already set first
mask0 to32 and second bit0 totrue. `canonical_units` binds the new clauses
to the concrete masks1 and32 and the tail bit predicate, without new variables.
The generator's primary variable numbering is reviewed manually, not parsed
or executed by Lean.

`packet_preserves_solution` closes compatibility with all earlier packets
for the same new exact formula. It supplies a satisfying extension for each
of the eleven frozen checked comparators on tail indices1,...,12; constructs
all twelve exact coupled-support flags and all792 five-position positive
clauses; and proves all7,140 monomial positive-subset clauses. The first
selected packet's remaining conditions follow from masks(32,1,32): its first
word is fixed, its second bit0 istrue, and its output is nonzero. Thus every
ordinary13-term formula supplies a model of all old and new mathematical
clauses simultaneously. This does not assume that a particular previously
chosen auxiliary assignment survives the construction.

The proof imports the already checked target-specific quotient, unit
normalization, coupled-support and monomial results. Its only cyclic-project
imports are the frozen target-independent comparator/gate lemmas and the
already verified new truncated-to-local-factor bridge required by the coupled
packet. No cyclic multiplication tensor or CRT support assertion is imposed
on T6. This result certifies a sound normalization packet, not a rank13 UNSAT
claim or a lower bound for the five-dimensional restriction.
