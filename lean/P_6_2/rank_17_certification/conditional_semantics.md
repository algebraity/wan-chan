# Conditional ordinary rank specification

[Conditional.lean](Conditional.lean) formalizes the prior
[rank-endpoint corollary](../../../proofs/P_6_2/rank_17_certification/rank_endpoint_corollary.md).
All five lower-bound and exact-rank statements retain an explicit
`FinalCodeCover.Certificate` argument. They do not assert that its complete
concrete finite data have already been accepted.

`no_sixteen` converts any exact sixteen-term coefficient formula into the
genuine-polynomial `OutputProfile.OrdinaryBound` using
`genuine_polynomial_iff`, then applies the complete code-cover implication.
`ordinary_coefficient_lower` appends zero terms to every purported formula of
length at most sixteen, including zero, and applies this contradiction.
`ordinary_full_polynomial_lower` uses the converse coefficient-polynomial
equivalence. The two exact-rank specifications join these universal lower
bounds with the independently verified seventeen-term witness.

Both input-factor families are arbitrary and independently quantified. Output
vectors are arbitrary eleven-coordinate vectors, including zero; repeated
terms are allowed. The polynomial statement retains every output coefficient
of the full product of two polynomials of degree less than six. The established
polynomial coordinate and linear-functional completeness proofs identify
these formulas with ordinary decompositions of the actual bilinear map.

The [scoped kernel record](../../../results/P_6_2/rank_17_certification/conditional_scoped_verification.json)
records all five statements with only Lean's standard logical axioms. The
[complete import audit](../../../results/P_6_2/rank_17_certification/conditional_formal_verification.json)
authenticates their mathematical dependency closure and freshly recompiles
the seventeen-term witness. The complete concrete certificate must be
supplied before these statements become unconditional rank theorems.
