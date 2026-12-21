# Three tight FLAG supports in a SEM radical

In any ordinary binary decomposition of the actual `sl3(F2)` tensor, if a selected factor family has weight four at two FLAG inputs lying in the radical of one SEM input, their active supports are disjoint. Consequently their sum has weight eight. If all three FLAG inputs in that SEM radical have weight four, their supports are three disjoint four-element sets and the SEM input has weight twelve.

This statement has no term-count premise. It uses neither a global minimum weight nor the newly reviewed no-FLAG-five theorem. Original full factors may be zero or repeated. The finite actual geometry is over `F2`; the elementary tight-alternating lemma below works over any field. No extension-field tensor-rank bound is asserted.

## Tight alternating matrices have no proportional paired factors

Let an alternating matrix of rank `d` have a decomposition

`M = sum_(i=1)^d a_i c_i^T`.

Both column matrices have rank `d`, since the matrix product has rank `d`. In particular every factor is nonzero. Suppose `c_i = lambda a_i`. Choose an input vector `v` dual to `a_i` on the independent columns: `a_j(v) = delta_(ij)`. Then

`M(v,v) = sum_j a_j(v)c_j(v) = lambda`.

Alternation makes the left side zero, contradicting `lambda != 0`. Therefore no paired factors are proportional. This argument does not assume that factors were initially nonzero or distinct; the necessary nonzero property follows from tightness.

For the actual tensor all contraction matrices are symmetric and alternating. In a tight four-term contraction both full opposite factors lie in its four-dimensional image, equivalently in the annihilator of its radical. This follows because the four independent columns span the image on each side.

## Actual geometry and support disjointness

The verifier reconstructs all 255 contractions directly from the packed `3 x 3` trace tensor. There are 21 rank-four FLAG directions and 28 rank-four SEM directions. For every SEM input `x`, its four-dimensional radical `W_x` contains exactly three FLAG inputs `y1,y2,y3`, with

`y1 + y2 + y3 = x`.

For each pair of these FLAG inputs,

`Ann(W_yi) intersection Ann(W_yj) = span(d_x)`,

where `d_x` is the nonzero trace-dual covector of `x`. All 84 pairs are checked explicitly. Their radical intersection is `span(x)` and their sum has contraction rank six. These supplementary identities are recorded so that the geometry can be reviewed separately from the support argument.

Fix a selected family `B` with weight four at `yi` and `yj`. A slot active at both inputs belongs to both tight contractions. Its two full opposite factors must therefore lie in the same one-dimensional image intersection. Tightness makes both factors nonzero, so they would be proportional. The preceding alternating lemma rules this out. Hence the two four-slot supports are disjoint and their binary sum has weight eight.

If all three FLAG weights are four, pairwise disjointness gives twelve distinct slots. At each such slot exactly one of the three FLAG evaluations is one. Since their sum is `x`, exactly those twelve slots are active at `x`. Thus `B(x)=12`.

For the canonical SEM input `64`, the radical is spanned by `[1,4,64,128]`, the three FLAG inputs are `[1,4,69]`, and the common image line for every FLAG pair is spanned by covector `128`. All 28 SEM inputs are handled literally; no unrecorded orbit assumption is used.

## Consequence for a selected twelve-live restriction

Suppose additionally that exactly twelve selected factors are nonzero on `W_x`; call their indices `J`. Every FLAG input above lies in `W_x`, so its active support lies in `J`. The three disjoint four-slot supports therefore partition `J`. Every selected factor indexed by `J` evaluates to one at `x`. The complementary slots vanish on all of `W_x`.

For a decomposition with at most eighteen terms, one can separately compose the analytically reviewed assertion that **every family is at least fourteen-live on every FLAG radical**. At a selected tight FLAG slice the four active opposite factors vanish on that FLAG radical. The live floor then forces exactly eighteen terms, exactly fourteen live opposite factors, and exactly those four zero slots in each opposite family. In the selected twelve-live SEM setup, every complementary slot outside `J` is consequently nonzero on each of the three FLAG radicals in both opposite families.

Only this last paragraph uses the analytically reviewed all-FLAG-live-fourteen premise, whose Lean composition remains pending. The disjoint-support and selected weight-twelve conclusions above do not use it. The companion SEM12 three-FLAG-four obstruction can keep that premise explicit without strengthening the generic support statement.

## Replay and pins

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_three_FLAG_tight_supports18/verify.py` from the repository root.

The replay checks 16,320 actual contraction coefficients, all 28 SEM records and 84 FLAG pairs, and all 28 invertible binary alternating `4 x 4` normal forms as supplemental support for the generic dual-vector proof. The finite normal-form check is not a substitute for that proof. It performs no solver calls and does not classify all selected SEM12 first codes.

- Data SHA256: `0d1d28e3d4dfcfcf79f1fdb989abc5d56ce4f535f3c4eae404ae4cfe573fb0c1`.
- Verifier SHA256: `89c24c8aaac0526062148b57623afdeef945c1ec9dabf093a7141ca84f49a5a8`.
- Actual tensor helper SHA256: `452a627e44b705946038d8876c4fad843a0cc03eff8893b9068c86600de18053`.

The local replay and Agent2's [independent review](ANALYTIC_INDEPENDENT_REVIEW.md) pass. Its separate packed-matrix audit reconstructs all 28 SEM records and 84 image intersections without importing this verifier. Formalization remains pending. No repository admission or global rank claim is made.
