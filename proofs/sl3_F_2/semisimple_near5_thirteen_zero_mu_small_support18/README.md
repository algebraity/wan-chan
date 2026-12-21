# The SEM13 zero-mu branch has opposite point weight at least eight

Let an ordinary expression for the actual `sl3(F2)` tensor have at most eighteen terms. Fix a semisimple input `x`, put `W=ker(M_x)`, and suppose `A(x)` has weight five. Choose a near-tight orientation in which all five corresponding `B` factors annihilate `W`, and assume the selected `B` family is exactly thirteen-live on `W`. Write `I` for those five slots and `J` for the thirteen live slots. Suppose in addition that `C_i(x)=0` for every `i in I`.

Then `C(x)` has weight at least eight. Equivalently the zero-`mu` branch of the [full SEM13 defect normal form](../semisimple_near5_thirteen_defect18/README.md) has `weight(h)>=8`. This package excludes opposite weights five, six and seven, in addition to the immediate tight-four exclusion. It does not exclude the whole SEM13 branch.

The proof uses the newly reviewed **analytic** [SEM12 closure](../semisimple_minimal12_exclusion18/README.md), which gives every family at least thirteen factors live on this SEM radical in an actual expression of length at most eighteen. That closure inherits the earlier analytic FLAG-no-five theorem. This dependency is explicit and acyclic: none of the SEM12 or FLAG proofs uses the present SEM13 obstruction. Lean composition is pending. There is no minimum-six assumption, solver premise or global rank-nineteen conclusion.

No original full factor is normalized, assumed nonzero or made distinct. Zero and repeated full factors are allowed wherever the stated hypotheses permit them. The five zero-on-`W` slots together with thirteen live slots already force exactly eighteen slots, so the certified global lower bound eighteen is not required by this theorem once its hypotheses are given.

## Two elementary rank facts

For a rank-four matrix slice represented by `k` active products, let `p,q` be the two active factor restriction ranks on its radical. Both full column spans contain the four-dimensional matrix image and have dimensions `4+p,4+q`. Sylvester's inequality therefore gives `p+q<=k-4`. This statement holds even when the active product list contains dependencies.

The actual restriction `tau(W,W,V)` factors in its first two inputs through `U=W/span(x)`. It is the three-dimensional alternating volume tensor with a three-dimensional full output space. The verifier checks this coefficientwise for all twenty-eight actual SEM inputs, including the full eight-coordinate output covectors.

Restricting the first `U` input to a line has matrix rank two. Restricting it to a plane has ordinary tensor rank at least four. Here is a formal proof of the latter bound. Both other flattenings have rank three. A hypothetical expression with three products would therefore have invertible three-column maps in both other modes, and its three first factors would be nonzero linear forms. The determinant of the resulting matrix pencil would be the product of those three forms times the two nonzero determinants. That is a nonzero **ordinary formal polynomial**. The actual pencil consists of alternating `3 x 3` matrices and its determinant is identically zero. The contradiction is coefficientwise, rather than an evaluation at binary points. In particular `X Y (X+Y)` is retained as the nonzero polynomial `X^2 Y+X Y^2`, even though it vanishes at every binary point. The finite data checks all seven quotient planes, their two full-rank flattenings, all formal determinant coefficients, and all twenty-seven products of three binary nonzero forms.

Finally, for any two planes `P,Q` of the three-dimensional `U`, the restriction of volume to `P x Q x U` is nonzero. The data includes an actual input witness for each of the forty-nine ordered plane pairs at every SEM input.

## Selected radical covectors cannot repeat six times

Every `B_j|W`, `j in J`, is nonzero. Suppose the same nonzero covector `q` occurs `m` times. Its kernel in `W` contains a two-plane avoiding `x`: if `q(x)=1` any plane in its three-dimensional kernel works, and if `q(x)=0` choose a plane in that kernel complementary to `span(x)`.

Every such actual avoiding plane has certified ordinary restriction rank at least eight. The five slots `I` and the `m` equal-`q` slots vanish on that plane in the selected mode, leaving at most `13-m` terms. Thus `m<=5`.

If `q(x)=1`, its entire three-dimensional kernel avoids `x` and contains an actual rank-ten pencil. Hence `13-m>=10` and the sharper bound is `m<=3`. The complete784 avoiding-plane and224 avoiding-hyperplane witnesses are inherited from the previously reviewed actual pencil tables; they are enumerated and checked again here.

These two multiplicity bounds hold for any thirteen-live selected family on a SEM radical in an at-most-eighteen-term expression, without the near-five hypotheses or the analytic SEM12 closure.

## Opposite weight five

Let `H` be the `C(x)`-active support. By hypothesis it is contained in `J`. Weight four is impossible: a tight rank-four slice puts the active full `B` columns in `Ann(W)`, contrary to their being live on `W`. Suppose `|H|=5`.

The near-five rank inequality and nonzero `B_H|W` force `A_H|W=0` and `rank(B_H|W)=1`. All five selected restrictions are therefore the same nonzero covector `q`. The sharper multiplicity bound forces `q(x)=0`.

Put `K=support(B(x))`, `k=|K|`. Both `I` and `H` are `B(x)`-inactive, so `K` is disjoint from them and `4<=k<=8`. Write `R` for the remaining `8-k` slots. Let `p=rank(A_K|W)` and `s=rank(C_K|W)`. The analytic SEM live-thirteen conclusion gives `p>=1`, because otherwise all five `H` slots and all `K` slots would be `A`-zero on `W`. It also gives `s>=1` when `k>=6`. The selected slice has `p+s<=k-4`.

For `p=1` restrict the first `W` input to the kernel of the active line; for `p=2` restrict it to the common kernel of the active plane. Every such kernel contains `x`, since `A_J(x)=0`. On `W_A x W_B x V_C`, all `I` terms vanish in mode `B`, all `H` terms vanish in mode `A`, and all `K` terms vanish on the chosen first kernel. Only `R` remains. The actual restricted tensor has rank at least four for `p=1`, and at least two for `p=2`.

The full possibilities are:

| selected `k` | allowed active ranks | number of `R` slots | contradiction |
|---|---|---|---|
| 4 | `p>=1`, `p+s<=0` | 4 | inconsistent ranks |
| 5 | `(p,s)=(1,0)` | 3 | plane restriction has rank at least4 |
| 6 | `(p,s)=(1,1)` | 2 | plane restriction has rank at least4 |
| 7 | `1<=p<=2`, `s>=1` | 1 | line/plane restriction has rank at least2 |
| 8 | `p<=2`, `s>=1` | 0 | line/plane restriction is nonzero |

The sole remaining case is `(k,p,s)=(8,3,1)`. There are no `R` slots. Let `gamma` be the active `C_K` radical line. Since `K` is disjoint from `H`, it annihilates `x`. Restrict mode `B` to `ker(q)` and mode `C` to `ker(gamma)` inside `W`. The outside `I` terms vanish in `B`, the `H` terms vanish in `B`, and the `K` terms vanish in `C`. Both quotient kernels are planes in `U`, so the actual volume restriction is nonzero. This contradiction closes weight five.

## Opposite weight six

Now suppose `|H|=6`. All six selected restrictions are nonzero. The opposite active `A_H` radical rank is positive too: six `A`-zero slots on `W` would violate analytic SEM live-thirteen. The six-term rank-four defect permits only active radical ranks `(1,1)`. Thus all six `B_H|W` equal one nonzero `q`, contradicting the multiplicity bound five.

## Opposite weight seven

Suppose `|H|=7`. Both active radical ranks are positive and sum to at most three. Selected rank one would give seven copies of one covector, already impossible. Thus the ranks are `rank(A_H|W)=1` and `rank(B_H|W)=2`.

Let `U0` be the common kernel of the selected rank-two restriction on `H`. If this two-plane avoided `x`, the `I` and `H` slots would vanish on it, leaving only six terms against its ordinary rank at least eight. Consequently `x in U0`, so every slot of `H` is `B(x)`-inactive. Again set `K=support(B(x))`, now with `4<=k<=6`, and let `R` have size `6-k`.

Let `alpha` be the `A_H` line, and `p=rank(A_K|W), s=rank(C_K|W)`. All these `A` restrictions annihilate `x`. For `k=4` the defect gives `p=0`, so the common kernel of `alpha` is a quotient plane, whose restricted tensor has rank at least four, larger than `|R|=2`. For `k=5`, the defect gives `p<=1`; intersecting the kernels of `alpha` and `A_K|W` leaves at least a quotient line, whose rank two exceeds `|R|=1`. For `k=6`, analytic SEM live-thirteen forces `s>=1`, and the defect again gives `p<=1`; the same quotient line has rank two while `R` is empty. As before, `I`, `H`, and `K` all vanish on the appropriate two-mode restriction. This closes weight seven, including the cases `p=0`.

## Scope and replay

The conclusion is the precise zero-`mu` support bound above. It does **not** prove that arbitrary two families of point weight five at a SEM input have the same five-slot support. Near-tightness can instead orient their zero radical restrictions toward each other, yielding a distinct two-cycle; that orientation is not eliminated by this package. The balanced SEM13 point-ten branch, nonzero-`mu` defects and zero-`mu` supports of weight at least eight remain separate research branches.

The source contains a flat packed `3 x 3` construction of the actual tensor. It checks every actual SEM radical, all256 ordered `W` input pairs with their full eight-coordinate outputs in each quotient construction, the exact784 avoiding pencils,224 rank-ten hyperplane pencils,1372 nonzero two-plane volume witnesses, seven formal determinant identities, twenty-seven nonzero formal products and the complete rank-zero-inclusive scalar covers. It calls no solver and trusts no polynomial negative inferred from binary point evaluation. The [independent review](INDEPENDENT_REVIEW.md) passes; formalization remains pending.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/verify.py`.

Data SHA256: `e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c`.
Verifier SHA256: `baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb`.
