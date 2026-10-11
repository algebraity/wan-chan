# Fifteen ordinary products for P_6(3)

The literal witness below gives ordinary tensor rank at most 15 for full multiplication of two polynomials of degree less than 6 over \(\mathbf F_3\). Agent 3 independently reviewed the semantics and approved its fresh public-path Lean verification on 11 October 2026. The complete [semantic explanation](../../../lean/P_6_3/rank_15_upper_bound/semantics.md) and [source/object audit](../../../lean/P_6_3/rank_15_upper_bound/verification.json) are public. This is an upper bound, with no claim of exact rank. The previously published interval is 14–15, as documented in the [primary-source notes](../../../references/P_6_3/wang_2026/notes.md).

## The object and the formula

Write \(a(x)=\sum_{i=0}^{5}a_ix^i\) and \(b(x)=\sum_{j=0}^{5}b_jx^j\). The desired answer has all eleven coefficients \(c_0,\ldots,c_{10}\), where
\[
 c_k=\sum_{i+j=k}a_i b_j.
\]
All arithmetic is in \(\mathbf F_3\); a literal 2 means \(-1\). For each of the fifteen rows of [witness.json](witness.json), with vectors \((\alpha_s,\beta_s,\gamma_s)\) of lengths 6, 6 and 11 respectively, compute
\[
 m_s=\left(\sum_i\alpha_{s,i}a_i\right)
     \left(\sum_j\beta_{s,j}b_j\right),\qquad
 c_k=\sum_{s=0}^{14}\gamma_{s,k}m_s.
\]
The two input vectors are separately specified. This particular upper witness has equal input vectors in each row, which is permitted for an ordinary algorithm; it places no equality condition on formulas in the lower-bound search.

## Construction

Use remainder evaluation at the six pairwise coprime monic polynomials
\[
 x,\quad x-1,\quad x+1,\quad x^2+1,\quad x^2+x+2,\quad x^2+2x+2.
\]
Each quadratic has no root in \(\mathbf F_3\), hence is irreducible. Their product with the three linears is \(M=x^9-x\). The finite remainder values provide nine scalar coordinates. Add \(c_{10}\) and \(c_9\), in that order, to obtain eleven scalar coordinates for a degree-at-most-10 polynomial. They determine that polynomial uniquely: subtract
\[
 c_9(x^9-x)+c_{10}(x^{10}-x^2)
\]
to obtain a polynomial of degree less than 9 with the same finite remainders. A degree-less-than-9 polynomial whose six remainders vanish is divisible by their degree-9 product, so is zero. Thus the output evaluation map is invertible. Its literal 11-by-11 matrix and inverse are in witness.json; the verifier checks both inverse identities over \(\mathbf F_3\).

Each linear remainder needs one scalar multiplication, costing three in total. For a quadratic \(q=x^2+s x+t\), let its two input remainders be \(A_0+A_1x\) and \(B_0+B_1x\). Compute
\[
 m_0=A_0B_0,\quad m_1=A_1B_1,\quad
 m_2=(A_0+A_1)(B_0+B_1).
\]
Because \(x^2=-s x-t\), the output remainder is
\[
 (m_0-tm_1)+\bigl(m_2-m_0-(s+1)m_1\bigr)x.
\]
The three quadratics therefore cost nine products. The highest two full-product coefficients satisfy
\[
 c_{10}=a_5b_5,\qquad c_9=a_5b_4+a_4b_5.
\]
Compute these using the additional three products
\[
 n_0=a_5b_5,\quad n_1=a_4b_4,\quad
 n_2=(a_5+a_4)(b_5+b_4),\qquad
 (c_{10},c_9)=(n_0,n_2-n_0-n_1).
\]
This gives \(3+9+3=15\) products. Apply the inverse output evaluation matrix to their eleven output coordinates. In some rows both input forms were multiplied by 2 so that their highest nonzero coefficient is 1; because \(2^2=1\), this preserves each product. This produces exactly the fifteen literal triples supplied in witness.json.

## Direct correctness certificate

For every \(0\le i,j<6\) and \(0\le k<11\), the literal rows satisfy
\[
 \sum_{s=0}^{14}\alpha_{s,i}\beta_{s,j}\gamma_{s,k}
 =\begin{cases}1&i+j=k,\\0&i+j\ne k.\end{cases}
\]
These are 396 identities in \(\mathbf F_3\). Expanding the fifteen products and distributing the sums proves the formula for every input pair, without trusting the interpolation generator or any external theorem. In particular the identities include degree 10; this is full polynomial multiplication, with no reduction modulo a polynomial.

The public [Witness.lean](../../../lean/P_6_3/rank_15_upper_bound/Witness.lean) imports the independently checked public [polynomial semantics](../../../lean/P_6_3/encoding_semantics/Polynomial.lean). Its `coefficients_exact` theorem checks all 396 identities using `decide +kernel`, followed by `all_products`, `genuine_products`, and `ordinary_rank_at_most_fifteen`. `genuine_products` identifies the reconstruction with the product in the actual ring \(\mathbf F_3[x]\), for arbitrary inputs in its degree-less-than-6 subspace. Printed dependencies are only Lean's standard `propext`, `Classical.choice`, and `Quot.sound`. No external source claim or native checker result is a proof premise.

The read-only verifier [verify.py](verify.py) independently checks the 396 tensor identities and both interpolation inverse identities. From the repository root run:

```sh
python3 proofs/P_6_3/rank_15_upper_bound/verify.py
```

The optional `--exhaustive` flag also checks all \(3^6\cdot3^6=531441\) actual input pairs. This is an explicit upper-bound proof, so CaDiCaL variables, clauses and UNSAT certificates are not applicable.
