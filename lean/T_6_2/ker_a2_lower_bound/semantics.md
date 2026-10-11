# Necessary support bounds for ker(a2)

**Status: CHECKED for the complete full-formula support theorem.**
All native support bounds, forty-eight ordinary transports, actual field
support/selected-term bridges, and the strict support induction are checked.
`Induction.ker_a2_support_at_least_thirteen` proves at least thirteen first
forms active on ker(a2), in every exact ordinary full T6 multiplication formula
of arbitrary length. This file does not assert a standalone lower bound for
arbitrary formulas of the restricted5-by6-by6 tensor, or rank-thirteen UNSAT.
The necessary forbidden-word clauses are a separate packet proof. Current successful source/object bindings and the
precise kernel outputs are retained in [verification.json](verification.json).
The matching complete analytical candidate is
[proof.md](../../../proofs/T_6_2/ker_a2_lower_bound/proof.md).

All vectors are monomial coefficient vectors in the actual F2[x]/(x^6)
quotient established by the separate checked encoding semantics. Every
coefficient formula has three arbitrary independent factor families. A
first form is counted as active on a subspace exactly when one of its
spanning-vector evaluations is nonzero. Repeated forms and zero terms are
allowed; no minimality or equality of input factors is assumed.

`Support.lean` proves the generic counting facts. A nonzero form on F2^3
is active on precisely six of its seven coordinate hyperplanes; the zero
form is active on none. Summing the checked eight-form identity gives
`seven_plane_support_sum`. Thus the seven bounds [7,9,9,9,9,9,9] imply at
least eleven forms active on the three-dimensional space. The analogous
four-form identity says that the three nonzero contractions of a binary
plane count each active form twice. `strict_support_count` proves that a
contained support omitting a specified active term has at least one fewer
position. `coefficient_active_exists` derives an actual first form active
at a coordinate from its nonzero multiplication coefficient.

`NativeBase.lean` gives twelve explicit multiplication masks and invertible
minors of the actual truncated contraction matrices. The rows begin at the
lowest nonzero coefficient and the columns begin at zero. Inverses are
explicit field matrices; `minor_checked` checks every matrix product with
the pinned kernel, and `minor_lower` invokes the checked general matrix
rank/minor principle. No external computation of a rank or a generic
valuation theorem is assumed. The tables correspond to the independently
reviewed [native certificate](../../../proofs/T_6_2/ker_a2_lower_bound/base_plane_certificate.json).
`input_evaluation` binds all fourteen plane bases and their three nonzero
vectors to ordinary scalar evaluation, exhausting all sixty-four actual
covectors. This is a finite field statement, not just an integer mask check.

`BaseLower.lean` proves both actual full-formula support bounds for
S_z=span(1,x,z), where z=x^3 or x^3+x^4. For five planes, the three certified
contraction ranks add to13 or17, and the exact binary count identity gives
lower7 or9. For the two other planes, the unit is1 or1+x. Actual output
postcomposition by its inverse changes the two unit slices into I and I+N.
The four normalized nilpotent masks are8,24,56,8. Their squared matrices
are zero, and each has an explicit rank-at-least-three minor. The checked
ordinary square-zero pencil theorem then gives at least nine active
positions. `postcompose_entries` links the transformed independent output
vectors to the actual contraction matrix product; `pencil_support` equates
the two-unit activation predicate with the original plane support. Finally
`base_support_at_least_eleven` closes the seven-plane argument for arbitrary
length full multiplication formulas.

`Transport.lean` is a generic coefficient bridge for the same truncated
target. Packed matrices are column masks. `coefficientNat_cast` proves that
the sum of Boolean products for basis inputs p,q, with p+q<6, casts to the
actual F2 transported tensor coefficient; terms with p+q>=6 are zero.
`parity_coefficient_identity` converts a verified even/odd identity into
the complete field coefficient identity by ZMod2 casts. `transport_exact`
then precomposes the first and second covectors independently and postcomposes
outputs. This generic lemma does not assume any numerical row is valid.

`Rows.lean` checks the forty-eight numerical premises separately. Each literal
row has a sparse parity coefficient check for every basis triple, checks the
actual field images of all target basis columns, and proves directional
parent-support inclusion. A finite cover shows that every actual64-mask
first covector active at the parent's distinguished direction annihilates the
image basis of some row of that parent. The cover does not identify the mask
with a canonical RREF form or trust an external orbit enumerator.
`dotNat_cast` and `activeOn_iff` connect integer parity and finite-list activity
to actual field scalar evaluation. `field_support`, `field_selected_cover`,
and `transpose_eval` give support inclusion and selected-term omission for
arbitrary actual field covectors, including dependent and repeated forms.

`Induction.lean` proves the complete support chain. Its computable finite-list
predicate `active` is proved equivalent to a nonzero evaluation on a spanning
vector; `support` counts positions satisfying that predicate. `base_bound`
identifies the checked native supports with lists[1,2,8] and[1,2,24].
`lift_parent` chooses a form nonzero at the distinguished x^5 or x^4 coordinate
from the genuine multiplication coefficient of that element times1. The
actual row cover selects a transport annihilated by this form. The transported
complete ordinary formula supplies the earlier target support lower bound.
Its support is contained in the original parent support by `field_support`,
and the selected original term is active on the parent but absent from that
transported support. The strict cardinality lemma increases the bound by one.
Checked metadata identify the first three target lists as one of the S_z
bases, yielding supports12 on[1,2,8,32], [1,2,24,32], and[1,2,8,16].
The last parent targets one of these, yielding support13 on
[1,2,8,16,32]=ker(a2). All three independent factor families are transported;
no small-length or minimality assumption is made.

All successful printed theorems depend only on standard `propext`,
`Classical.choice`, and `Quot.sound`, with no custom axiom, `sorry`, or native
decision oracle. Lean4.34.1 and pinned mathlib revision
`d13f23b723b8a846827a245b89c10fc7d3f11612` are used. Public source hashes
already approved for live packets are unchanged.
