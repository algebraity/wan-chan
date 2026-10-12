The following eighteen-term certificate represents ordinary multiplication
in \(A=\mathbb F_2[x]/(x^7)\). Its literal coefficient proof and independent
native checks are complete; Lean formalization and its semantic audit remain
separate before this upper bound is used.

The ordered basis is \((1,x,x^2,x^3,x^4,x^5,x^6)\). Bit \(i\) of a mask is
the coordinate of \(x^i\). An input mask defines the corresponding linear
form, and an output mask defines an actual element of \(A\). Each pair of
input forms is independently chosen; the certificate is an ordinary
bilinear algorithm, with repeated input forms permitted. In these
conventions the proposed formula is

\[
 ab=\sum_{s=1}^{18}\alpha_s(a)\beta_s(b)\gamma_s.
\]

| Term | First input mask | Second input mask | Output mask |
| ---: | ---: | ---: | ---: |
| 1 | 1 | 1 | 83 |
| 2 | 2 | 56 | 62 |
| 3 | 2 | 58 | 94 |
| 4 | 3 | 3 | 74 |
| 5 | 3 | 39 | 32 |
| 6 | 4 | 5 | 4 |
| 7 | 5 | 4 | 116 |
| 8 | 8 | 8 | 120 |
| 9 | 11 | 11 | 88 |
| 10 | 12 | 12 | 8 |
| 11 | 14 | 14 | 104 |
| 12 | 26 | 31 | 16 |
| 13 | 27 | 30 | 80 |
| 14 | 35 | 3 | 32 |
| 15 | 62 | 2 | 96 |
| 16 | 72 | 82 | 64 |
| 17 | 73 | 75 | 64 |
| 18 | 85 | 24 | 64 |

The complete literal list is [witness.json](witness.json). For all
\(0\leq i,j,k<7\), it satisfies the finite identities

\[
 \sum_{s=1}^{18}
  \operatorname{bit}_i(\alpha_s)
  \operatorname{bit}_j(\beta_s)
  \operatorname{bit}_k(\gamma_s)
  = [i+j=k]\quad\text{in }\mathbb F_2.
\]

There are exactly 343 identities. In the intended quotient,
\(x^i x^j=x^{i+j}\) when \(i+j<7\) and is zero otherwise. Thus the right
side above is precisely the multiplication tensor. Expanding both input
linear forms shows that the left side is the coefficient of \(a_i b_j\)
in output coordinate \(k\). Equality of these coefficients proves the
formula for every pair of inputs. The zero output for every basis product
of degree at least seven is included in the finite check.

Run `python3 proofs/T_7_2/rank_18_upper_bound/verify.py` from the repository.
This checker reads only the literal witness, checks all 343 coefficients,
and independently compares all 16,384 ordered seven-bit input pairs with
direct polynomial multiplication truncated to seven coefficients. It calls
neither the author's certificate generator nor the author's rank verifier.
[native_verification.json](native_verification.json) records this successful
check and exact artifact hashes. Native verification is not a substitute
for the required Lean proof of these identities and the actual quotient
semantics.

The literal triples were extracted from unconstrained index 207 of
Chengu Wang's MIT-licensed author certificate. Its
[retained primary-source provenance and license](../../../references/T_7_2/wang_2026/notes.md)
are separate from the coefficient proof. The author's lower bounds and
backtracking proof are not premises of this upper-bound construction.
