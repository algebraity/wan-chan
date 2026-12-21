# A tight SEM frame cannot complement this FLAG four-circuit

This is a standalone actual binary matrix obstruction. Let x be any actual SEM input and y a FLAG input commuting with x. A tight four-product decomposition of M_x cannot have a selected subframe which, together with a translated four-circuit of the form below, gives M_y.

The theorem has explicit full-factor matrix hypotheses. It requires no eighteen-term decomposition, SEM12 exclusion, FLAG live bound, no-five theorem, global optimality or minimum-six assumption. A potential application to a P4/H3 own-four remainder must separately establish those hypotheses. It does not eliminate all P4/H3 or all FLAG cases by itself. The global rank remains18–19.

## Exact matrix hypotheses

Work over F2. Let W=rad(M_x) and N=Ann(W), with x SEM and y FLAG in W. Suppose four full ordinary products form a tight expression

`M_x=sum_(i=1..4) a_i tensor c_i`.

For an arbitrary four-bit word d, put

`K=sum_i d_i a_i tensor c_i`.

Suppose six full columns C_1,...,C_6 form a rank-five map whose unique nonzero relation is a word b of weight four. Let h be any full covector and put A_j=C_j+h. Define

`R=sum_(j=1..6) b_j A_j tensor C_j`.

The claimed impossible additional equation is

`M_y=K+R`.

All columns are full eight-bit covectors. The two inactive R slots and all original full lifts are unrestricted beyond these exact hypotheses. No projected pair equality suffices.

## The translated active four-circuit is alternating rank two

The four active C columns have rank three, because their only relation is the all-one word on that four-element support. Write them u,v,w,u+v+w with u,v,w independent. Their sum is zero, so the common full translation cancels:

`R=sum_active (C_j+h) tensor C_j=sum_active C_j tensor C_j`.

This is alternating. Its diagonal is the sum of the four C columns, hence zero. In the independent u,v,w coordinates its matrix is

`[[0,1,1],[1,0,1],[1,1,0]]`.

This matrix has rank two; its only radical line is span(1,1,1). The full independent embedding into eight dimensions preserves the rank. This argument is a full ordinary product identity. It makes no Boolean substitution into formal input variables.

The verifier checks all168 ordered rank-three binary four-circuits in dimension three, the positive two-minors of their Gram matrices and every one of their eight full translation choices. These finite controls calibrate the generic coordinate proof; no physical input normalization of the tensor is asserted.

## The actual two-plane fixes R completely

Tightness of the four-product M_x expression makes the two four-column maps independent, with both spans exactly N. Hence K belongs to N tensor N and vanishes when either input lies in W.

Put D=span(tau(W,W,-)). For every actual SEM/commuting-FLAG pair the full image of M_y on W is

`L=D intersect Ann(W_y)`,

a two-space. Since K vanishes on W and R=M_y+K, the full image of R contains L. But R has rank two, so its image is exactly L.

There is a unique nonzero alternating matrix over F2 with full row/column image L: for any basis(l1,l2), it is

`R_L=l1 tensor l2+l2 tensor l1`.

Indeed an alternating two-by-two coefficient matrix has only one off-diagonal parameter, and that parameter must be the sole nonzero binary scalar. Therefore the hypothesized R equals R_L and the hypothesized K is forced to be

`K_y=M_y+R_L`.

The verifier checks this actual L-image statement on all W inputs for all84 actual pairs. It gives an explicit two-product decomposition of K_y, a positive two-minor and thus exact rank two. It separately supplies a positive four-minor for

`M_x+K_y`.

No negative rank computation is trusted in the contradiction.

## The four-product complement is impossible

Because the four a columns and four c columns are independent, selecting d entries gives a matrix of rank exactly |d|. Thus rank(K_y)=2 forces exactly two entries of d to be one.

The complement of those two terms is

`M_x+K_y=sum_i (1+d_i) a_i tensor c_i`.

It has at most two ordinary products and therefore matrix rank at most two. The actual stored positive four-minor proves its rank is at least four. This contradiction completes the theorem.

The finite calibration gives rank(R_L),rank(K_y),rank(M_x+K_y)=(2,2,4) for all84 actual SEM/commuting-FLAG pairs. In the analogous SEM/SEM setting the final rank need not be four; no extension to that case is claimed.

## Conditional remainder application

If a separate own-four P4/H3 argument has established A_y=C_y=ones on the six remainder slots, full rank-five remainder maps with common kernel b=B_R(y), full A_R=C_R+h, selected B_IH(y)=0, and |b|=4, then the four tight x terms are the present a_i,c_i frame and the full B=y slice is exactly M_y=K+R. The theorem excludes |b|=4 when y is FLAG.

This paragraph is a conditional application, not a claim that the listed remainder premises follow from this matrix package. Once those premises are supplied, the weight-six alternative for b is retained. Existing local controls, unrestricted own-four cases and SEM kernel alternatives are not discarded.

## Frozen replay

Run `PYTHONDONTWRITEBYTECODE=1 python -B proofs/sl3_F_2/semisimple_FLAG_tight_frame_complement_obstruction_F2/verify.py`.

Data SHA256: `81283479369feb1e02d7e7db108c154409fb2b149d1b929e95e039291049d32d`.
Verifier SHA256: `7a420040fddb700aae5ac0b4327c89e166ff7decb9162cefb5ed8cb3bf33b8e3`.

Initial freeze and ordinary JSON-round-trip replay pass in2.320 and2.370 seconds. Independent review passes in0.645 seconds; see [the independent review](INDEPENDENT_REVIEW.md). Audit `f89c3ae0ebc328058d17b6757b869ee7a991ba0648bcf83a39e0e88adcc633bb`, receipt `336ca6ed7bc666edaa0fac95d2757407ce0dee9d4e95963507b21acf0fb8b87d`. Lean formalization remains pending. This packet changes no solver, retained proof, production model or earlier frozen mathematical package.
