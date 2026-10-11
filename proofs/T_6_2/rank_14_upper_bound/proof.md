# Explicit ordinary rank-14 upper bound for T_6(2)

**Status:** Approved in Lean with a fresh public-source kernel audit. See
[Witness.lean](../../../lean/T_6_2/rank_14_upper_bound/Witness.lean),
[complete semantic correspondence](../../../lean/T_6_2/rank_14_upper_bound/semantics.md),
and [verification record](../../../lean/T_6_2/rank_14_upper_bound/verification.json).
This formula proves an upper bound, without excluding rank thirteen.

Let A=F_2[x]/(x^6), with ordered basis (1,x,x²,x³,x⁴,x⁵). A six-bit integer m
represents the vector with coefficient bit i in position x^i. In an input
slot it represents the linear form a ↦ sum_i bit_i(m) a_i. Each gamma below
is an actual output vector in this same basis. All scalar arithmetic is
in F_2.

The following fourteen triples give, for every a,b in A,

ab = sum_s alpha_s(a) beta_s(b) gamma_s.

| s | alpha mask | beta mask | output mask |
|---|------------|-----------|-------------|
| 1 | 1 | 22 | 37 |
| 2 | 1 | 35 | 59 |
| 3 | 1 | 52 | 27 |
| 4 | 2 | 20 | 14 |
| 5 | 3 | 21 | 46 |
| 6 | 4 | 15 | 36 |
| 7 | 5 | 13 | 20 |
| 8 | 6 | 9 | 12 |
| 9 | 7 | 10 | 28 |
| 10 | 12 | 7 | 8 |
| 11 | 14 | 6 | 40 |
| 12 | 20 | 3 | 16 |
| 13 | 26 | 2 | 48 |
| 14 | 38 | 1 | 32 |

The two input forms are independent. In particular, this is an ordinary
bilinear algorithm over F_2, with repeated input forms permitted. The full
machine-readable list is [witness.json](witness.json).

## Complete coefficient proof

In this quotient, x^i x^j is x^(i+j) when i+j<6 and is zero otherwise.
Consequently its multiplication tensor has coefficient
T(i,j,k)=1 exactly when i+j=k, for 0≤i,j,k<6. For each of these 216 triples
of indices, the displayed masks satisfy

sum_s bit_i(alpha_s) bit_j(beta_s) bit_k(gamma_s) = T(i,j,k).

The Lean theorem `Upper14.coefficients_exact` checks these literal identities
in actual `ZMod 2` using `decide +kernel`. Expanding the linear forms shows
that the coefficient of a_i b_j in output coordinate k is precisely the
left side of this identity. Thus equality on all basis pairs implies the
formula for every input, proved by `Upper14.all_products`.

The imported
[quotient formalization](../../../lean/T_6_2/encoding_semantics/Quotient.lean)
constructs the genuine quotient by X^6, its six-element power basis, and a
linear coordinate equivalence. It proves the basis-product rule above from
x^6=0. `Upper14.quotient_products` identifies the reconstructed expression
with multiplication of the actual quotient elements. Every quotient element
has these coordinates, so the statement covers all intended inputs.
`Upper14.ordinary_rank_at_most_fourteen` packages the formula as the
existence of fourteen ordinary rank-one terms.

## Independent reproduction and provenance

Run `python3 proofs/T_6_2/rank_14_upper_bound/verify.py` from the repository.
This separate checker compares all 216 coefficients and all 4096 ordered
input products using direct truncated convolution. It neither calls the
author's verifier nor parses the author's certificate.

The literal formula was extracted from the unconstrained upper-bound entry
of Chengu Wang's MIT-licensed certificate. See the retained
[provenance and license](../../../references/T_6_2/wang_2026/notes.md).
The extraction's correctness is not a premise: the literal coefficients in
the displayed list are checked directly against the specified tensor in
both Lean and Python. No external lower bound is used in this proof.
