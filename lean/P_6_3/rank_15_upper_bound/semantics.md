# Ordinary upper bound 15 for P6 over F3

**Status: CHECKED.** [verification.json](verification.json) records a successful
fresh public-path compilation with unchanged source and source/object hashes.
The four printed theorem dependencies use only `propext`, `Classical.choice`,
and `Quot.sound`. The coefficient check uses `decide +kernel`, so the finite
proof is accepted by the ordinary Lean kernel and introduces no native-decide
axiom or external certificate premise.

[Witness.lean](Witness.lean) defines 15 literal triples. Each first and second
factor is an actual six-coordinate `ZMod 3` covector, and each third factor is
an actual eleven-coordinate output vector. Their entries are the field values
zero, one, and two. `coefficients_exact` checks all 6×6×11 = 396 coefficient
identities against the full-product tensor from
[the checked target](../encoding_semantics/semantics.md).

`all_products` applies the target's symbolic coefficient-soundness theorem.
`genuine_products` then gives equality of actual polynomial-ring products for
every pair of degree-less-than-six inputs. The result retains every output
degree zero through ten. No quotient convention, cyclic output reversal, or
discarded high coefficient enters this proof.

`ordinary_rank_at_most_fifteen` supplies an explicit length-15 ordinary formula.
The displayed witness happens to use equal first and second input arrays, which
is valid for an upper bound on ordinary rank. This equality is a property of
these 15 chosen triples only; it imposes no restriction on any lower-bound
search or any universal decomposition theorem.

The mathematical correctness premise is the checked literal identity, not the
external literature's interpolation algorithm or an unverified certificate
decoder. The independent construction, literal table, Python checker, and
literature provenance are documented in
[the matching proof](../../../proofs/P_6_3/rank_15_upper_bound/proof.md).
The result establishes an upper bound only; no lower bound or exact rank is
claimed by this directory.
