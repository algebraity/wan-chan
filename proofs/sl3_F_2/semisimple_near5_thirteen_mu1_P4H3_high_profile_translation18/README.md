# The remaining high central profile: full translations and diagonal constraints

This package treats the precise P4/H3 branch with B(x)=4 whose selected G10 expression on the middle central-hyperplane class has profile index3, in the pinned order. At canonical x=64 its central E has basis[5,64,128], its ten first counts are[4,0,2,0,2,0,2], and its common K4 kernel point is y=69, an actual FLAG. The preceding tight-four remainder theorem gives all three full R6 spans equal to S_y=D+Ann(W_y), dimension five. The same setup at all physical inputs is covered by the84 actual SEM/FLAG pairs recorded here.

The following are necessary completion constraints, not a negative theorem:

- A_R(y)=B_R(y) is the all-one six-word, and C_R is a full six-column circuit.
- A_Rj=B_Rj+h for one COMMON FULL covector h in Ann(W_y).
- Q=C_R(y) is the common unique full kernel word of A_R and B_R, with weight four or six.
- If the full outside C_IH rank is seven, Q is all six; rank eight retains weights four and six.
- The two nonzero radical lines alpha,beta are distinct. Their full D sections satisfy CH1+CH2=alpha_D+beta_D. Moreover h differs from this full sum by one of four vectors in N intersect Ann(W_y).

All original full lifts, including those of CH1 and CH2, remain covered. The analytic FLAG-no-five and SEM12 predecessors are explicitly pinned. No global point-minimum-six or preliminary optimality is used. Point seven, the outside-C-rank-eight case, and the global rank remain unresolved.

## Full six-column matrix identities

Only R contributes at A=y, because y is the full outside-A kernel and K annihilates W in A mode. Also only R contributes at B=y: y is the common K|E kernel and I/H selected factors vanish on E. We know B_R(y)=ones6 from the fixed first profile.

A(y) is at most six and at least four. A(y)=4 is impossible: a tight rank-four slice would make the four corresponding B_R factors annihilate y, whereas all six B_R(y)=1. A(y)=5 is excluded by the analytic FLAG-no-five theorem, since y is FLAG. Therefore A_R(y)=ones6.

The full matrices at A=y and B=y are the same actual alternating M_y. Hence

    sum_R B_j tensor C_j = M_y = sum_R A_j tensor C_j.

The rank-five C_R map has a one-dimensional kernel. Alternation at A=y,B=y gives sum_R C_j=0, so that kernel is exactly span(ones6). Each coordinate row of A_R+B_R belongs to this kernel. Thus A_j+B_j=h is constant across all six columns. This is a full eight-dimensional equality.

Each of A_R,B_R spans S_y, so h lies in S_y. Its value at y is zero, since both A_j(y) and B_j(y) are one. As S_y contains Ann(W_y) with codimension one and evaluates nontrivially at y, h lies in Ann(W_y).

## The common point word Q

Let Q=C_R(y). It is nonzero because C_R spans S_y, which evaluates nontrivially at y. The two full alternating identities at (y,-,y) and (-,y,y) place Q in the kernels of B_R and A_R. Both maps have rank five, so their unique kernel words are Q. Alternation at(y,y,y) makes Q even. No unit or odd word is retained by this argument.

If Q had weight two, the corresponding two full A columns would coincide and the corresponding two full B columns would coincide. The two ordinary summands could be replaced EXACTLY by

    A_i tensor B_i tensor (C_i+C_j).

Both original selected B restrictions on W are nonzero. This same-full-tensor replacement reduces the selected B W-live count from thirteen to at most twelve and keeps at most eighteen terms. It contradicts the analytic SEM12 exclusion. This is a full merge; no projected-only column equality is used and no global-optimality premise is needed. Thus Q has weight four or six.

If C_IH has full rank seven, the preceding remainder theorem forces its kernel to be the SAME y. Then C(y) is supported entirely on R, so its point weight equals |Q|. Weight four would be tight and force the corresponding full A/B factors to annihilate y, contradicting their value one. Hence Q=ones6 in that branch. For outside C rank eight, the word weight four remains a separate open case.

## Ordinary full-output diagonal

On formal repeated input w in W in the first A and selected B modes, I vanishes through B_I|W=0 and K through A_K|W=0. The H contribution is alpha(w)beta(w)(CH1+CH2). The R contribution, using A_R=B_R+h and the FULL matrix identity sum B_R tensor C_R=M_y, is

    M_y(w^[2]) + h(w) M_y(w),

where the first term means the coefficientwise Frobenius square of the linear-input expression, not evaluation followed by Boolean reduction. Alternation gives equality of this vector quadratic with alpha*beta*(CH1+CH2).

Put L=D intersect Ann(W_y), a two-space. For any basis(l1,l2) of L the actual FULL output on W is

    M_y(w)=l1(w)l2+l2(w)l1.

This is checked on the four basis coefficients, and additionally all sixteen W inputs, for every actual pair. The kernel in W is span(x,y). The restrictions of alpha,beta and h therefore belong to L|W: alpha(y)=0 because y kills A_IH, beta(y)=0 because y belongs to E, and h annihilates W_y. The map D->W* is injective, so all these restrictions have unique full D sections.

Write h|W=a*l1+b*l2. The three ordinary coefficient vectors at l1^2,l1*l2,l2^2 are respectively

    (1+a)l2,  b*l2+a*l1,  (1+b)l1.

If a=b=0 their output span has rank two, whereas alpha*beta times one full vector has rank at most one. Thus this case is impossible. For the other three cases, the displayed quadratic is its h_D full output vector times the product of the other two distinct nonzero L linear forms. Ordinary factorization, or the complete coefficient comparison here, gives

    alpha_D != beta_D,
    CH1+CH2 = h_D = alpha_D+beta_D.

In particular this is a full output equality, stronger than agreement after restriction to W. The full translation remains h=h_D+n with n in N intersect Ann(W_y), of dimension two: all four n are retained.

The verifier compares all ordinary coefficient triples for four h restrictions, all nine ordered alpha/beta pairs and EVERY full eight-bit candidate CH difference. Across all84 physical pairs there are774,144 comparisons, yielding exactly six factorizations per pair. Squares are stored as their own coefficients. No use of X^2=X occurs.

## Complete preimages and limits

Each allowed full CH difference has all128 point-one choices for CH1 retained, with CH2=CH1+d_C. These preserve both point-one values at x. All504 factorization records include the four full translation lifts and all128 full CH pairs; the full C_IH rank and all remaining tensor equations remain to be imposed.

The actual84-pair set is reconstructed from the28 SEM centralizers and their three FLAG points. No arbitrary physical GL normalization is used. The support and full-span implications rely on the stated earlier actual profile/remainder cover, not on calibration samples. Existing genuine local rank-ten controls are unchanged.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py` after freezing. Independent review passed (audit `b22c35659072443800f58906a6a89d4c28d1f42c1310484cb22743f3d419593a`); Lean composition is pending. The global certified interval remains18--19.
