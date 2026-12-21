# P4/H3 own-four: all three remainder maps are six-circuits

For the precise P4/H3 mu-one form with B(x)=4, the common rank-four point y has all three remainder point words equal to ones6. All three full R maps have unique kernel ones6. The four tight K slots all have B_j(y)=0. Consequently the full B=y matrix is supported only on R, B(y)=6, and the three full R Gram matrices equal M_y.

This necessary form covers all nine possible rank-four y for every SEM x, including both FLAG and SEM y. It adds no selected-G rank assumption, no global optimality or live hypothesis beyond the preceding common-point theorem, and no discarded full lift. It is not a whole own-four negative.

## Inherited original-factor facts

The common-point predecessor gives I5,H3,K4,R6; both outer R point words at y are ones6. All three full R spans are S_y=D+Ann(W_y), rank five, and every R selected factor B_j is W-live. The full A/C maps have unique nonzero kernel b=B_R(y), while B_R has unique kernel ones6. It has already shown that b has weight four or six; the quotient argument below also covers every proper even nonzero b, including weight two.

It gives the full equality A_R=C_R+h_AC, with h_AC in Ann(W_y), and beta(y)=0. Every I/H selected factor therefore vanishes at y. The four tight x products have both opposite full factors in N=Ann(W), and their maps are independent. The first y matrix, at A=y, is

    M_y = sum_all_R B_j tensor C_j.

The selected y matrix, at B=y, is

    M_y = K_y + sum_j b_j A_j tensor C_j,
    K_y = sum_K B_j(y) A_j tensor C_j in N tensor N.

These are the same actual symmetric bilinear matrix after the indicated mode identification. All equalities use full original columns.

## A full quotient excludes every proper b support

Let P be the span of the C_R columns with b_j=1. Since the full C map has rank five and kernel exactly span(b), dim(P)=|b|-1. The inactive C classes are independent modulo P. Indeed a relation among their quotient classes would extend by an active combination to a full C relation with a nonzero inactive coefficient, while its only possible full relation b has every inactive coefficient zero.

Project the THIRD full factor space modulo P in the two matrix identities above. The active R sum in the selected y identity disappears, so the remaining matrix K_y has first full image contained in N. In the A=y identity, only inactive R terms remain. Their C classes are independent; quotient duals can isolate each original full B_j. Therefore every inactive B_j belongs to N. This contradicts its original W-live membership in J.

There can be no inactive R slot. Thus b=ones6, and all three full R maps are six-circuits. The verifier calibrates the quotient independence with canonical rank-five six-column maps for all thirty-one nonzero even kernel words, retaining unit input coordinates and arbitrary full embeddings. For every proper support it checks all nonzero inactive combinations outside P. The generic proof, rather than a finite normalization of actual factors, retains every full original lift.

## The selected tight subframe at y is zero

The selected R sum is now

    sum_R A_j tensor C_j = sum_R C_j tensor C_j,

because A=C+h_AC and sum_R C_j=0. A full six-circuit Gram matrix has rank exactly four. To see this, choose any five independent columns. In their basis the six columns are e1,...,e5,e1+...+e5, so their Gram matrix is I5+J5. Its kernel is the one-space of all ones and its rank is four. The source gives a positive four-minor, checks the full kernel, and calibrates all thirty-two common full translations. Since each C_j(y)=1, this Gram matrix has image Ann(W_y).

Therefore K_y=M_y+Gram(C_R) is alternating and has full image contained in Ann(W_y). It also lies in N tensor N, so its image is contained in the actual two-plane Ny=N intersect Ann(W_y). Over F2 the only nonzero alternating matrix on that plane is its nonzero wedge.

Write L=D intersect Ann(W_y). On W the actual M_y is the wedge on L. For every one of the 252 physical (x,y) pairs, the actual difference

    K0 = M_y + wedge(L)

is exactly the nonzero wedge on Ny. Both L and Ny have dimension two. The source reconstructs this literal full matrix identity and supplies positive two-minors for both plane wedges. It checks all W images; this is not inferred from binary point determinants alone.

If K_y were nonzero it would equal K0. The Gram matrix would then be M_y+K0=wedge(L), of rank two, contradicting its rank four. Thus K_y=0 for both FLAG and SEM y.

The four original tight K opposite maps are independent. A selected subframe has rank exactly its number of active entries, so K_y=0 forces every B_K(y)=0. With I/H also zero and all R values one, B(y)=6.

## Full translations and their complete ordinary preimages

All three y matrices are now represented only by R, with every point evaluation one. Comparing them and using each six-circuit kernel yields common FULL translations

    A_R=B_R+h_AB,
    C_R=A_R+h_AC.

Both translations belong to Ann(W_y). Since sum B_R=0, the y matrix identities give

    M_y = sum_R B_j tensor B_j
        = sum_R A_j tensor A_j
        = sum_R C_j tensor C_j.

The predecessor already determines the D-section of h_AC to be beta. Repeat A and B input formally on W. The I contribution vanishes through B_I|W=0, K through A_K|W=0, and the H contribution is alpha*beta times the FULL difference C_H1+C_H2. The R output is M_y(w^[2])+h_AB(w)M_y(w). Ordinary square coefficients are retained.

The complete six-monomial full-output comparison gives h_AB,D=alpha_D+beta_D, with alpha,beta distinct nonzero in L, and the exact FULL equality C_H1+C_H2=alpha_D+beta_D. Each h_AB retains the four full lifts differing by Ny; the predecessor independently retains the four h_AC lifts. No relation between their N lifts is imposed. The source checks all 395,136 coefficient comparisons over the 252 pairs, with exactly six full factorizations per pair. No Boolean square reduction or projected/full equality shortcut enters this step.

## Status

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Own freeze and ordinary replay pass. Independent review passed (audit `8cebdc5e74c14e085891573bdce8c2371e12477c37d2a56e29f02ef73d10367e`); Lean composition is pending. All full factors, zeros and repeats permitted by the hypotheses remain in the proof, and no local positive control or frozen predecessor was changed. The SEM/FLAG finite six-frame completion arguments are separate. The global certified interval remains 18--19.
