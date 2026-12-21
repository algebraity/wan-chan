# Equal active planes are impossible at own-eight in the precise P4/H3 form

The precise binary mu-one point-seven P4/H3 form with selected `B(x)=8` cannot have equal active opposite W quotient planes. This excludes the equal-plane subcase, not the whole own-eight branch. Unequal active planes remain open.

The proof uses the original eighteen slots and full factors. It adds no FLAG or SEM live-floor, global optimality, minimum-six, solver or small-G-rank premise after the precise predecessor form. The [equal-plane full middle form](../semisimple_near5_thirteen_mu1_P4H3_point8_equal_plane_middle_form18/README.md) has independent review and supplies the complete original-factor reduction used here.

## Equal-plane consequences used

Let P be the common two-plane of opposite covectors on `U=W/span(x)`. The eight supplied outer columns have rank seven. The complete rank-one extension cover forces alpha outside P and a unique permitted third covector kappa outside P for that first factor. Writing

`lambda=(c+h1)|W`, `mu=(h1+h2)|W`,

the only retained H patterns are `lambda=0, mu=kappa` and `lambda=mu=kappa`. Thus either `c_W=h1_W` or `c_W=h2_W`, and in both cases `h1_W+h2_W=kappa`.

Both original R products have their first and third factors outside P. This also follows directly from the rank-seven supplied list: the four K products span `P tensor P`, H supplies only one new direction modulo it, and both R products must supply the other two. In the positive rank-one extensions any product with its first factor in P also has its third factor in P. The verifier checks the original R evaluations in every one of the 1,344 retained supplied lists.

Let u be the unique nonzero quotient input annihilating P, and choose a physical lift y in W. Put `z=x+y`. Alpha, kappa, and the first and third covectors of both R products all evaluate to one at both y and z; they annihilate x. All original K opposite restrictions vanish at both inputs.

## One original C support is too small

The original full outside C factors are

`C_I=(u0,c+U1,c+U2,c+U3,c)`,

where all `u0,Uj` belong to `N=Ann(W)`, while `c(x)=1`. Therefore every I point value is zero at a W input v satisfying `c(v)=0`.

Exactly one of y,z has `c(v)=0`; choose that v. The retained H patterns force the values of `C_H1,C_H2` at v to be `(0,1)` or `(1,0)`. The remaining `C_H0(v)` is an unrestricted binary value. All eight K C factors vanish at v, whereas both original R C factors evaluate to one. Hence the original eighteen-slot C point support has size

`weight(C(v))=3+C_H0(v)<=4`.

All eight binary possibilities for the H pattern, `c(y)` and `C_H0(y)` are included in the frozen support table. Every full N lift vanishes at v because v lies in W; no full lift or unused tensor equation was set to zero.

## The point matrix and tightness contradict that support

The actual input v is nonzero. Every nonzero actual contraction has matrix rank at least four. The verifier includes an explicit positive four-by-four minor for each of the 255 nonzero inputs, and checks that each point matrix kills its own input.

If `C_H0(v)=0`, then only three original products are active and cannot represent that actual matrix. If `C_H0(v)=1`, exactly four original products are active, so the actual matrix has rank exactly four. In a tight four-product matrix expression, every active full A column lies in the matrix image. The matrix is symmetric and v is in its radical, so each of those A columns evaluates to zero at v.

Both R slots are active in C at v, but their original A factors evaluate to one at v. This contradicts tightness. Thus both choices are impossible, and equal active planes are excluded.

This argument requires neither the separate Cartan-kernel corollary nor a new-point SEM13 normal form. It works directly with the same original slots and preserves their factor coordinates.

## Complete calibration and reproduction

The frozen verifier checks all 1,344 retained outer lists, all eight full original point-support patterns, all 255 positive actual four-minors, and every one of the 196 physical kernel pairs across all twenty-eight SEM centers. The actual tensor helper uses flat 3-by-3 arrays and is pinned separately. No arbitrary physical GL8 normalization is assumed.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Both freeze and ordinary JSON round-trip replay pass. Data SHA256: `bcacf234a26bb5a8be6d15819c6639be60376bad29f11e502fd325e74f890c72`; source SHA256: `47671ae548fac91e09519404a237b4ed19d2724e76d58a2999001c13d6562e12`.

The [independent review](INDEPENDENT_REVIEW.md) passes; Lean composition remains pending. The remaining unequal-plane own-eight completion is separate, and this proof makes no global rank claim.
