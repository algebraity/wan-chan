# Seventeen ordinary products for full P_6(2)

Status: complete literal analytic upper-bound proof with fresh independent native verification. Agent 3's matching actual-polynomial Lean formalization remains required before release. This proves only rank at most seventeen.

Let \(F=\mathbb F_2\), and write \(a(x)=\sum_{i=0}^5a_i x^i\), \(b(x)=\sum_{j=0}^5b_jx^j\). The requested answer retains all eleven coefficients of the genuine product, degrees zero through ten. For a six-bit mask \(h\), let \(h_i\) be bit \(i\), and let \(h(a)=\sum_i h_i a_i\). An eleven-bit output mask denotes the actual polynomial \(\sum_{k=0}^{10}h_kx^k\). All sums and products below are in \(F\); multiplication is never reduced modulo an output polynomial.

The following independent factor triples compute the product using seventeen scalar products:

| First form mask | Second form mask | Output vector mask |
| ---: | ---: | ---: |
| 1 | 1 | 219 |
| 2 | 2 | 66 |
| 3 | 3 | 46 |
| 6 | 6 | 116 |
| 7 | 7 | 60 |
| 12 | 12 | 216 |
| 16 | 16 | 528 |
| 18 | 18 | 136 |
| 24 | 24 | 368 |
| 27 | 27 | 232 |
| 32 | 32 | 1752 |
| 37 | 37 | 192 |
| 41 | 41 | 24 |
| 48 | 48 | 928 |
| 54 | 54 | 184 |
| 56 | 56 | 480 |
| 63 | 63 | 248 |

Let \((u_s,v_s,w_s)\) be the coordinate rows obtained from those masks, also retained explicitly in [witness.json](witness.json). For each \(0\le i,j<6\) and \(0\le k<11\), their literal bits satisfy
\[
\sum_{s=0}^{16}u_s(i)v_s(j)w_s(k)=[i+j=k].
\]
These 396 finite identities are a complete correctness certificate. Indeed, expanding
\[
\sum_{s=0}^{16}\left(\sum_i u_s(i)a_i\right)
\left(\sum_j v_s(j)b_j\right)w_s(k)
\]
and interchanging the finite sums gives
\[
\sum_{i,j}a_i b_j\sum_su_s(i)v_s(j)w_s(k)
=\sum_{i+j=k}a_i b_j,
\]
the genuine product coefficient. This argument holds independently at every output degree through ten, so equality of all coefficients gives equality in \(F[x]\). Every input polynomial of degree below six has those coordinates. Thus the table is an ordinary seventeen-term formula for every input pair.

The first and second covectors are independently specified. They happen to be equal in this upper witness, which is permitted for an ordinary algorithm and supplies no premise about formulas in the rank-sixteen lower-bound problem. The output masks have eleven coordinates, including values above 63; they are not six-coordinate quotient outputs.

The literal table was extracted preparatorily by Agent 4 from unconstrained entry 546 of the separately MIT-licensed [Wang certificate](../../../references/P_6_2/wang_2026/cert_full_q02_n06.pb.txt). [The retained provenance](../../../references/P_6_2/wang_2026/notes.md) records the source tree and certificate hash. The published upper seventeen is attributed to Montgomery in [the source notes](../../../references/P_6_2/montgomery_2005/notes.md), but neither the extraction routine nor any author's correctness assertion is a proof premise: only the literal coordinate identities above are needed.

The read-only [verify.py](verify.py) freshly passed all 396 coefficient identities, exact mask/coordinate agreement, and all 4,096 ordered input products using independent binary full convolution. Reproduce from the repository root:

```sh
python3 proofs/P_6_2/rank_17_upper_bound/verify.py
```

Agent 3 should kernel-check these literal identities over actual `ZMod 2`, apply the unrestricted full-polynomial coefficient semantics, and state both coordinate and genuine polynomial upper-bound theorems. Native verification corroborates that proof and is not a replacement for it. CaDiCaL variables, clauses and refutation streams are not applicable to this constructive upper bound.
