# Necessary forbidden-word clauses and ordinary lower13

**Status: CHECKED.** [Exclusions.lean](Exclusions.lean) uses the completed
[full-formula support proof](../ker_a2_lower_bound/semantics.md), the genuine
truncated quotient, and the frozen checked unit and slot-symmetry lemmas.
It passed Lean4.34.1 with pinned mathlib revision
`d13f23b723b8a846827a245b89c10fc7d3f11612`. Commands, timestamps, unchanged
source/object hashes and printed axiom output are in
[verification.json](verification.json). All closed theorems depend only on
standard `propext`, `Classical.choice`, and `Quot.sound`; no custom axiom,
`sorry`, native decision oracle, or reported literature lower bound is used.
The matching analytical proof is
[proof.md](../../../proofs/T_6_2/ker_a2_exclusion_packet/proof.md).

Every exact ordinary length13 formula has the following necessary independent
word exclusions, at every summand position:

    first mask  not in [0,4,5,6,7]
    second mask not in [0,4,5,6,7]
    output mask not in [0,8,24,40,56].

Masks encode monomial coefficients of arbitrary field covectors or output
vectors; no equality of the first and second families is imposed. The output
mask is the actual vector in the monomial basis, without a reversed basis
convention. All positions are included, including canonical selected index0.

The complete support theorem gives at least thirteen first forms active on
ker(a2)=span(1,x,x^3,x^4,x^5) in every full ordinary formula, irrespective of
its length. `support_le_length` bounds this count by the total number of
positions. Therefore `ordinary_length_at_least_thirteen` proves the ordinary
global lower13 for the actual T6 target. Coefficient exactness is equivalent
to the genuine quotient multiplication problem by the separately checked
encoding semantics, including completeness of arbitrary input functionals.
This theorem rules out lengths below13; it does not rule out length13.

For a length13 formula, a first form0 or4 is identically zero on ker(a2).
The support predicate then omits that specified position and has at most12
positions, contradicting support13. For first forms4,5,6,7, first-input
precomposition by multiplication by units1,5,7,3, respectively, sends that
form to4. The corresponding inverse unit compensates the output vectors;
the second forms remain independent and unchanged. `bad_normalizes` checks
these four field covector identities using the checked unit table (normalizer
indices0,10,22,31). The actual unit tensor transport preserves exactness for
the entire ordinary formula. The zero form uses the identity transport.
`no_first_forbidden` applies the support contradiction to this exact
transported formula, counting repeated/zero/dependent positions faithfully.

`no_second_forbidden` uses the checked commutativity coefficient symmetry,
exchanging independent first and second factor lists. For the output,
`coefficient_flip` sends (u,v,w) to (rev(w),v,rev(u)), where rev(i)=5-i.
Its actual truncated tensor identity is T(5-k,j,5-i)=T(i,j,k), checked for
all coefficients. The output words[0,8,24,40,56] reverse to input words
[0,4,6,5,7]; the explicit `reversalIndex` accounts for the swapped5/6
ordering. Thus `no_output_forbidden` constrains actual output vectors,
without assuming a symmetric decomposition or importing a cyclic tensor.

`differentWordClause` is exactly the six-literal clause excluding one unsigned
word: coordinate i contributes the negative primary bit when the forbidden
word's bit is1, and the positive primary bit when that bit is0. OR of all six
literals istrue exactly when the word differs from the forbidden word.
`differentWord_exact` checks all4,096 pairs of six-bit words with the kernel.
`packet_sound` combines this exact Boolean statement with `mask_exclusions`,
proving all13 times5 times3 =195 necessary clauses, with no auxiliary variables.
Unlike a symmetry normalization, every labeled ordinary formula satisfies
these clauses directly. Consequently they remain compatible with all earlier
existence normalizations and necessary packets.

The actual Python generator and variable allocation require manual comparison
with this exact interface before production publication. This formal result
certifies necessary primary clauses and global lower13. It does not assert a
standalone lower13 for an arbitrary5-by6-by6 restriction formula or a rank13
UNSAT result; a restricted-only extension bridge and the solver outcome are
separate work.
