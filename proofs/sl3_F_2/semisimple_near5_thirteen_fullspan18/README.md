# Full span and inside point floors in the SEM13 near-five branch

Fix a semisimple rank-four input `x` of the actual `sl3(F2)` tensor, and write `W_x=ker(M_x)`. Suppose a decomposition has a five-slot `A(x)` support `I`, that `B_I|W_x=0`, and that the remaining set `J` has thirteen slots live on `W_x`. Then the thirteen **full** selected covectors `B_J` span all eight dimensions.

More precisely, put `s=rank(C_I)`, so `4<=s<=5`. At every nonzero input `v`, the inside point weight satisfies the slice-union inequality

`weight(B_J(v)) >= 8-dim(W_x intersect W_v)-s`,

where `W_v=ker(M_v)`. When `v in W_x`, the stronger direct matrix floor also holds:

`weight(B_J(v)) >= rank(M_v)`.

No minimality of the thirteen-term restriction is used. There is no no-FLAG-five, all-FLAG-live-fourteen or global minimum-six premise. The full lifts of every factor remain free. The full-span conclusion is a necessary condition, not an exclusion of this branch or a new global tensor-rank bound.

## A general slice-union inequality

Let `T` be a symmetric trilinear tensor on an `n`-dimensional vector space and write `T=sum_i A_i tensor B_i tensor C_i`. Suppose the slice at `A=x` is supported on a subset `I`. Its image in the last covector space is contained in `span(C_I)`. For any input `v` in the middle mode, put `H={j outside I:B_j(v)!=0}`. The image of the slice at `B=v` is contained in

`span(C_I union C_H)`.

Consequently the sum of the two slice images is contained in that same space, and

`dim(im(M_x)+im(M_v)) <= rank(C_I)+|H|`.

For symmetric contraction matrices, `im(M_u)=Ann(ker(M_u))`. Thus

`dim(im(M_x)+im(M_v)) = n-dim(W_x intersect W_v)`.

Rearranging proves the inequality. This is an ordinary dimension argument over any field; it does not require factor independence, nonzero terms, or a tight slice. In particular it retains all full factor extensions. Only its specialization to the actual binary geometry below is asserted here.

In the near-five setting, the rank-four `A=x` slice is supported on the five slots `I`. Hence `span(C_I)` contains `Ann(W_x)`, so `4<=s<=5`. Taking `H` among the thirteen remaining slots gives the stated bound.

If `v in W_x`, all outside middle factors vanish there. The entire `B=v` contraction is then supported on `J`, proving the direct lower bound `weight(B_J(v))>=rank(M_v)`.

## The actual binary geometry

For each of the twenty-eight SEM inputs `x`, there are exactly 240 nonzero inputs outside `W_x`. Their complete partition is

| rank(M_v) | dim(W_x intersect W_v) | inputs | inside weight floor using s<=5 |
|---|---|---|---|
| 4 | 2 | 12 | 1 |
| 4 | 1 | 27 | 2 |
| 6 | 0 | 156 | 3 |
| 6 | 1 | 45 | 2 |

These four classes contain all 240 outside inputs. If `s=4`, each displayed floor increases by one. The fifteen nonzero inputs inside `W_x` have contraction ranks four or six and inherit those matrix floors directly. Thus every nonzero input `v` has `weight(B_J(v))>=1`. No nonzero input annihilates all thirteen full covectors, so `rank(B_J)=8`.

A shorter proof of full span alone is also available. If a nonzero `v` annihilates all `B_J`, conciseness and `B_I|W_x=0` give `v outside W_x`. Its full `B(v)` slice uses at most five slots, so it has actual rank four. Both `Ann(W_x)` and `Ann(W_v)` lie in the span of the five full `C_I` columns. Their sum has dimension at least six because every outside rank-four input has radical intersection dimension at most two. This contradicts the five-column bound.

## Replay and scope

The verifier constructs the actual trace-commutator tensor directly from the fixed eight-dimensional matrix basis. It checks all 255 contraction matrices and radicals, identifies exactly twenty-eight SEM inputs, and reconstructs the complete 240-input partition for each. No automorphism orbit, external catalogue, solver or SEM12 classification is used. It also enumerates all pairs of subspaces of `F2^4` to check the annihilator-sum dimension identity as a small algebraic calibration. The general dimension proof above, rather than that finite calibration alone, supplies the theorem.

This package can be applied to the SEM13 branch of an at-most-eighteen expression after the near-tight orientation supplies `B_I|W_x=0`. The generic theorem itself needs no global lower bound eighteen. The sharp local SEM12 restriction witnesses are unaffected, and this is not an unconditional lower bound thirteen for that restriction.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_near5_thirteen_fullspan18/verify.py`.

- Data SHA256: `017503a899075737ad8e5a82e1ff51731a083cfcddc1477be0529f87990579cd`.
- Verifier SHA256: `7e675a5d87d6a44ad810f2f9a64f9759ed29b0c5874fddee87d21bf23da95369`.

Local replay and Agent2's [independent review](ANALYTIC_INDEPENDENT_REVIEW.md) pass. Its direct packed-matrix audit reconstructs all 255 slices, 6,720 outside intersections, 420 inside points and 4,489 annihilator calibration pairs without importing this verifier. Lean formalization remains pending.
