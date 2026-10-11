# Coupled low-four-coordinate support from the certified local rank-nine result

**Status: CHECKED.** `Restriction.lean` passed Lean 4.34.1 with mathlib
revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. The fresh successful
source/object binding and axiom audits are in [verification.json](verification.json).
Closed theorems use only standard `propext`, `Classical.choice`, and
`Quot.sound`, with no custom axiom, `sorry`, or native decision oracle. The
matching complete proof and finite data are in
`proofs/T_6_2/local_factor_restriction`.

For an arbitrary ordinary length-r formula for F2[x]/(x^6), at least eight
terms have both first and second covectors nonzero on
V=span(1,x,x^2,x^3). Outputs remain arbitrary, including zero after projection.
The mask statement is

    8 <= card {s // alpha[s]%16 != 0 and beta[s]%16 != 0}.

This is a necessary condition for every labeled solution. No normalization,
minimality, equal-input-factor, or nonzero-output assumption is used.

## A new checked target bridge

The actual T6 tensor comes from its genuine truncated quotient semantics.
Restrict both input bases to the first four monomials and apply the output
projection P, whose six-coordinate row masks are [45,54,10,40].
`restrictedTensor` is defined directly from these actual truncated entries.
The four-by-four matrix E has columns [1,6,3,13], and D has inverse columns
[1,5,7,14]. `input_inverses` checks both inverse products in `ZMod 2`.

The target on the other side is the already certified native multiplication
in B=F4[epsilon]/epsilon^2, over F2, with basis
1,theta,epsilon,theta epsilon and theta^2=theta+1. The existing C6 proof
establishes that every ordinary B formula needs at least nine terms. This
is a previously proved mathematical result about B, not a cyclic constraint
assumed to hold for the new quotient.

`corrected_coefficients` checks all 64 actual-field identities

    B(E a,E b) = P(T6(a,b)) + a[3]*b[3]*1_B

on the four-dimensional input bases. Bilinearity gives the identity on all
inputs. The only monomial pair in this restricted product reaching degree
six is x^3*x^3. Its truncated product vanishes, and the displayed rank-one
correction accounts for the difference. No assertion that P is an algebra
homomorphism on all of T6 is made.

`inverse_coefficients` separately checks the exact compensated coefficient
identity used to transform the corrected tensor into native B by D on both
inputs and identity on the output. Correctness does not depend on a
certificate-generating program, polynomial remainder implementation, or
informal appeal to basis invariance.

## Retaining precisely the coupled support

`projected_exact` expands a genuine T6 formula into an ordinary formula for
the projected restriction. Its first and second covectors are restricted to
V; its actual output vectors are multiplied by P.

The predicate `good` says both input restrictions have a nonzero coefficient.
If it fails, at least one complete restricted covector is zero, so that
term vanishes on every input pair. `exact_subfamily_both` proves this
elimination entry by entry, then reindexes the retained subtype to
`Fin(card)` using a genuine finite equivalence. The matching whole triples
are retained; there is no independent manipulation of one factor list.

`restriction_length_at_least_eight` appends exactly one correction triple
to a length-m projected formula using `Fin.cases`. The sum expansion proves
an actual length-(m+1) corrected formula. The checked input transport then
gives native B multiplication with the same number of terms. The closed
certified `LocalRankNine.at_least_nine` theorem yields 9<=m+1, hence m>=8.
This proves `coupled_support_at_least_eight` for every actual T6 formula.
Zero or repeated retained terms remain allowed throughout.

`low_mask_nonzero` checks all 64 unsigned masks: a low-four-coordinate
restriction is nonzero exactly when the word modulo sixteen is nonzero.
`mask_coupled_support_at_least_eight` therefore states the exact original
primary-word predicate, with independent alpha and beta masks and arbitrary
actual output vectors.

The reused C6 imports supply only its certified native B result and generic
coefficient transport. The new T6 projection, correction, inverse coefficients,
and support deletion are all independently checked here. No cyclic CRT or
pure-input membership clause is transferred to T6.

The theorem justifies the mathematical support count. Any Boolean indicators,
cardinality clauses and numeric CNF allocation implementing it need their
own exact gate/subset semantics and generator review. This module does not
parse a CNF emitter or claim a rank-thirteen solver conclusion.
