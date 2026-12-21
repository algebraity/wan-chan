# Own-eight forces active radical ranks two and two in the precise P4/H3 form

In the precise binary [mu-one point-seven P4/H3 form](../semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/README.md), suppose the selected point weight is `B(x)=8`. Both active opposite restrictions to `W=rad(M_x)` then have rank exactly two. Their full eight-coordinate column spans both have dimension six.

This is a necessary condition. It does not exclude selected weight eight, or any complete P4/H3 branch. The only mathematical input after the stated precise form is the actual semisimple four-space volume restriction and the ordinary matrix rank inequality. In particular this supplement does not use the new own-four exclusion, any new FLAG or SEM live floor, a selected-G rank hypothesis, global optimality, a global minimum-six assumption, a solver result, or an extension-field classification. All factor lifts, zero factors and repeated factors allowed by the precise form remain free.

## Supports and the one-product H contribution

Keep the original slots `I5`, `H3`, and `G10`, and the full factors from the linked form. Here `B_I|W=0`, the restrictions of `A_H` are `(0,alpha,alpha)`, and the restrictions of `B_H` are `(beta,beta,beta)`, where `alpha,beta` annihilate `x`. Every `A_G` and `C_G` also annihilates `x`.

On `W_A x W_B x W_C`, the I contribution is zero. The entire H contribution is the single ordinary product

`alpha tensor beta tensor ((C_H1+C_H2)|W)`.

The last factor annihilates `x`, because the two original H factors each evaluate to one at `x`. This identity uses the original full factors; it makes no identification between their still-free lifts.

All eight slots `K=support(B(x))` lie in G: both I and H are inactive at `x`. Exactly two slots `R=G\K` remain. Set

`p = rank(A_K|W)` and `q = rank(C_K|W)`.

These restrictions annihilate `x`, so `0<=p,q<=3` on the quotient `U=W/span(x)`.

## A plane of volume requires four ordinary products

The actual tensor on `W^3` descends to the alternating volume tensor on the three-dimensional U. The verifier independently constructs the twenty-eight actual semisimple matrices, their radicals, and quotient bases using direct flat `3 x 3` matrix multiplication. It checks all 114,688 W-cube coefficients, as well as all 196 physical quotient-plane restrictions.

Restrict one input of volume to any two-plane P. Both other flattenings have rank three. If this restricted tensor had at most three ordinary products, it would have exactly three nonzero products. In both other modes the three column factors would be bases. Its `3 x 3` matrix pencil would therefore have determinant

`det(B) det(C) l_1(X,Y) l_2(X,Y) l_3(X,Y)`,

with all three linear forms nonzero. This is a nonzero ordinary formal polynomial. The actual pencil is alternating, has odd size three, and has identically zero determinant, a contradiction.

The finite calibration checks both flattening ranks and every determinant coefficient for all seven quotient planes. It also records all twenty-seven unreduced products of three nonzero binary linear forms. Squares are retained: `X Y (X+Y)=X^2 Y+X Y^2` is nonzero as a formal polynomial despite vanishing at all binary input pairs. No Boolean polynomial reduction is used. Four explicit products are recorded for each plane as a positive control, so each plane restriction has ordinary rank exactly four.

## Excluding rank zero and rank one on either active side

Suppose `p<=1`. The active A restrictions have a common kernel in U of dimension at least two. Choose a quotient plane P in that kernel and restrict the actual tensor to `P_A x U_B x U_C`.

Every K term vanishes in the first mode. I still vanishes in the middle mode. H contributes at most one ordinary product, and the two R slots contribute at most two more. This gives an expression with at most three products for the actual volume-plane restriction, contradicting its rank four. Thus `p>=2`.

The same argument restricting the third input proves `q>=2`. The argument includes the zero-rank cases and possible zero compressed H contribution.

## The selected slice forces equality

The selected `B=x` slice is the actual rank-four matrix `M_x`, represented on the eight original K slots. Its row and column images are `N=Ann(W)`, of dimension four. Therefore the two full active column spans contain N and have dimensions exactly `4+p` and `4+q`.

Sylvester's inequality through eight columns gives

`4 = rank(M_x) >= (4+p)+(4+q)-8 = p+q`.

Combining `p,q>=2` with `p+q<=4` gives `p=q=2`; the full active ranks are six and six. No active column independence or nonzero-factor premise was used.

## Reproduction and scope

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. The frozen data records the complete sixteen rank-pair cases, all physical volume calibrations, all ordinary determinant products and the exact source/data pins of the precise full form. The verifier was run both with `--freeze` and normally, so its JSON round trip is checked. The [independent review](INDEPENDENT_REVIEW.md) passes; Lean composition remains pending. No global rank claim is made.

Data SHA256: `dc2b84394b2d4e56773507590fb52806ec11713edb9b4fcfcbdef61a9ff29cf6`.
Verifier SHA256: `b422074bcf68f5ca16f23d2c51243b9433c66719daf017119fc1e08b67771285`.
