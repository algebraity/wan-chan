# Semantic correspondence of the ordinary rank-twelve result

Status: the complete closed chain passed Lean kernel verification, including
the genuine-quotient lower bound and the unrestricted ordinary-rank theorem.
All concluding axiom audits contain only `propext`, `Classical.choice`, and
`Quot.sound`; source/object bindings are recorded in `verification.json`.

The certified result is ordinary tensor rank exactly twelve for
A=F2[x]/(x^6−1). `Final.lean` states the closed lower bound
`TanukiC62.Rank12.at_least_twelve`, its direct genuine-quotient version
`genuine_quotient_lower_bound`, the exact solver support counts
`support_counts`, the unrestricted rank-eleven impossibility
`no_rank_eleven`, and the witness/minimality conjunction
`ordinary_rank_exact_twelve`. The matching complete analytic proof is
`proofs/C_6_2/rank_12_lower_bound/proof.md`.

## Requested object and notion of rank

The imported quotient formalization uses the actual field `ZMod 2` and the
actual quotient `AdjoinRoot (X^6−1)`. Its monic degree-six modulus gives a
six-dimensional monomial basis (1,x,...,x^5), not a guessed coordinate space.
`basis_mul` proves cyclic index addition in this genuine quotient;
`quotient_multiplication` proves that its coordinate multiplication is
convolution with coefficient tensor T(i,j,k)=[i+j≡k mod6].

`coefficientExact u v w` quantifies all 216 coefficient identities of a
length-r formula over F2. Both input covectors and every output vector are
arbitrary. `coefficient_sound` and `coefficient_complete` give both directions
between these equations and multiplication on every coordinate input pair.
`LinearForms.lean` proves that every ordinary input linear functional has
precisely such basis coefficients. The coordinate map is a linear equivalence
with the genuine quotient, so every quotient input and output is represented.
This is ordinary tensor rank over F2, without an input-factor equality,
symmetric-rank, border-rank, extension-field, or approximate interpretation.

The final genuine-quotient theorem explicitly takes an algorithm that computes
`coordinates(fromCoordinates a * fromCoordinates b)` for all vectors a,b,
uses the checked completeness theorem, and derives r≥12. The independently
checked twelve-term witness computes that same multiplication on all inputs.
Their conjunction says an exact formula exists at twelve terms and every
exact formula has at least twelve, which is the usual definition of rank
exactly twelve.

## Genuine CRT coordinates, without an external rank-additivity premise

`CRT.lean` gives two explicit 6×6 field matrices. The forward rows are masks
[63,42,45,54,10,40]; the inverse columns are [21,63,20,5,45,27]. Kernel checks
prove both matrix inverse identities. `forward_inverse` and
`inverse_forward` therefore hold for every actual field vector.

The target block tensor is the direct sum of the two-dimensional dual-number
multiplication D=F2[delta]/delta² and the four-dimensional local multiplication
B=F4[epsilon]/epsilon² over F2. Its first two and last four coordinates have
exact native slice tables; all cross products are zero. Both coordinate
multiplication coefficient identities are verified against the actual cyclic
tensor in the field. The first and second block restriction identities are
also checked. Thus the matrices identify the requested algebra's ordinary
multiplication with these two native blocks. No abstract CRT theorem or
unproved tensor-rank additivity statement is imported.

`Transport.transport_exact` expands the coefficient sums using that exact
inverse-coordinate identity. It transforms each input covector by the inverse
matrix transpose and each output by the forward matrix. The two covectors
stay independent. This is a proof of the transformed formula itself, not an
informal appeal to basis invariance.

## The local block needs nine terms

The complete hyperplane proof is in
`../local_hyperplane_rank_8_direct/semantics.md`. It excludes every seven-term
formula for H×B→B, H=span(1,theta,theta epsilon). It includes the exhaustive
seven-profile classification, complete output normalization, all 4096 free
output triples per profile, and the actual-field relation certificates in all
904 surviving cases. The conclusion is the closed coefficient theorem
`HyperplaneCertificate.no_h_seven`.

`Wrapper.lean` proves the exact transport from B to H. The coefficient
identity epsilon*1=epsilon forces a first covector active at epsilon. Every
four-dimensional covector has a complete four-bit representation. A finite
table of twelve unit normalizers covers every possible selected covector and
sends it to the epsilon coordinate covector under transpose multiplication.
Explicit inverse matrices and every coefficient of the compensated identity
u⁻¹((u x)y)=xy are checked. `transport_first` transforms only the first
covectors and compensates in the outputs; second covectors remain arbitrary.

The normalized selected covector vanishes on the three basis vectors of H.
Restricting an eight-term formula to H and deleting that selected term by
`Fin.sum_univ_succAbove` gives an actual seven-term H formula, contradicting
the checked hyperplane result. Appending zero summands preserves every
coefficient equation; an inductive padding theorem therefore covers all
lengths at most eight. The generic wrapper states its H theorem as an explicit
parameter, rather than an axiom. `Local.lean` instantiates that parameter with
the closed checked hyperplane theorem and proves unconditionally that every
ordinary B formula has length at least nine.

## The dual-number block needs three terms

The D tensor in `CRT.lean` has slice column masks [1,2] and [2,0]. Explicit
field inverses prove rank-two contractions for 1 and 1+delta; an invertible
one-dimensional minor proves rank at least one for delta. Hence any formula's
first active counts on those three inputs sum to at least five. A single
binary covector contributes at most two to that sum; this is checked for every
actual two-dimensional covector. Summing over terms gives 5≤2r and thus r≥3.
`DualNumbers.formula_length_at_least_three` states this ordinary arbitrary-
length formula bound, including zero terms.

## First-factor purity gives two disjoint groups

The earlier checked `pure_crt_factor_constraints` result proves that every
first covector in a length-eleven cyclic formula has one of eighteen nonzero
masks. It does this directly from restricted-space contraction minors and a
complete binary-code obstruction, independently of the new local bound.
Its proof of zero exclusion also uses a restricted-space obstruction, so
there is no circular rank-twelve premise.

`Counts.mask_support` checks the inverse-transpose image of every allowed
mask in the actual field. The three original masks [21,42,63] vanish on the
four-dimensional block; the other fifteen allowed masks vanish on the
 two-dimensional block. This is exactly the original-mask predicate `inDual`
used in the solver cardinality packet.

For each block, `Counts.support_counts` restricts both input and output
coordinates of the transformed formula. `Transport.exact_subfamily` then
removes precisely the terms whose first covector is zero on that block and
reindexes the retained subtype by an equivalence to `Fin(card)`. All retained
summands keep their actual second covectors and outputs. The D lower bound
requires at least three terms in the three-mask group; the B lower bound
requires at least nine in its complement. Only first-factor purity is needed.
No matching support assertion about both inputs or the output is a premise.

`complement_counts` proves those complementary cardinalities sum to eleven.
Consequently 3+9>11 excludes a length-eleven formula. `no_rank_eleven_vectors`
uses the complete mask representation to remove any requirement that the
first covectors were supplied as integer masks. The earlier closed arbitrary-
length lower bound eleven then excludes all shorter lengths and gives r≥12
for every ordinary cyclic formula. `Final.lean` instantiates every explicit
local premise; its concluding theorems have no local-rank or finite-certificate
hypotheses left for an external caller to supply.

## Exact upper bound, verification and trust boundary

`../rank_12_upper_bound/F2Witness.lean` checks the twelve-term table against
all 216 actual field coefficient identities. Its `quotient_products` theorem
therefore computes genuine quotient multiplication on every pair of inputs.
The upper witness happens to have equal input covectors; that property is
confined to this one explicit upper-bound construction.

The environment is Lean 4.34.1 with mathlib revision
d13f23b723b8a846827a245b89c10fc7d3f11612. Finite checks use ordinary kernel
`decide` or `decide +kernel`, which skips duplicate elaborator reduction and
still checks the decision proof in the kernel. All symbolic proofs are
ordinary Lean proof terms. Final closed
axiom audits contain only the standard `propext`, `Classical.choice`, and
`Quot.sound`, with no custom axioms, `sorry`, or `native_decide`.

`verification.json` binds each checked source hash to its compiled artifact,
exit status, timestamps, and printed axiom audit. The production checks
capture each source hash before and after compilation. An earlier unfinished
batch was stopped for observed memory pressure and retained only as scratch
history; it supplies no checked artifact or proof to this chain.

The mathematical rank conclusion is a closed proof about genuine quotient
multiplication. It does not rely on the Python CNF emitter, CaDiCaL, floating-
point computation, imported literature assertions, certificate-generation
software, or external nullspace calculations. The solver independently checks
the augmented Boolean search instance, with mathematical constraints justified
by these proofs. Its numeric variable bookkeeping and emitted-file checks are
recorded in the separate CDCL result and encoding explanations; they are not
silently claimed to be parsed by Lean.
