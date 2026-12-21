# Every full-rank-two G output at weight ten transfers to mu one

Every precise zero-mu SEM13 instance with C(x)=10 and rank(span(full C_G))=2 yields a precise mu-one SEM13 instance using the same original summands. The direct weight-ten self-transfer is impossible by the binary Cartan cross-code theorem. Thus the distinct weight-ten frontier can be restricted to three independent full C_G columns, while the mu-one targets remain open.

The result does not exclude all weight ten or mu one. It explicitly inherits the earlier analytic SEM12/FLAG chain. Its transfers retain all original full factors and at most eighteen terms; the argument does not alter a full tensor by a local-only rewrite.

## Reduction to the all-three-active case

Use I5,H10,G3, W_x and the active A_H Cartan kernel E from the [earlier full domains](../semisimple_near5_thirteen_zero_mu_point10_domains18/README.md) and complete FLAG-kernel exclusion. The actual output image of tau(E,W_x,V) is D_E of dimension two. Under the stated hypothesis span(full C_G)=D_E, so every C_G annihilates E and both other Cartan centralizers.

The three G first evaluations agree at the other two E points because all A_G(x)=0. Their number j is at least two by the paired actual matrix floors. The [two-active-G theorem](../semisimple_near5_thirteen_zero_mu_point10_rank2_two_G_transfer18/README.md) already transfers j=2 to mu one. It remains to handle j=3.

## A near-five point and its forced full orientation

At the two other Cartan points the A weights sum eleven: their I supports partition five slots and all three G act at both. If n outside I terms act at one point, its full C slice span has dimension at most n+2, since all three C_G span only two. Actual rank four requires n>=2. Applying the same bound at the other point requires 5-n>=2. Therefore n is two or three, and the paired A weights are five and six. Name v the near-five point with two I and all three G active.

Those five full active C columns span at most four dimensions. They contain the rank-four actual image Ann(W_v), so their span is exactly Ann(W_v). Thus the C-zero orientation is forced without choosing a matrix factor normalization. The earlier SEM12 exclusion makes the selected C radical-live count exactly thirteen at v.

The two active I C columns are independent modulo D_E; otherwise their union with the G columns would span fewer than four dimensions. Consequently the unique relation among the five full outside C columns is precisely the unique full C_G relation Q, supported only on the three G slots. This includes every rank-two three-column map, including repeats and permitted zero columns; no circuit assumption is made.

## Alternation determines the transfer type

At the pair of inputs A=v,B=v, the I terms vanish in B because v belongs to W_x, while H vanishes in A because v belongs to E. Every A_G(v)=1. Alternation therefore gives the full covector equation

`0=tau(v,v,-)=sum_G B_g(v) C_g`.

The binary G point word is thus either zero or Q. All I B factors also evaluate zero at v. The new source A, selected C, other B outside point word is consequently either zero or its precise unique kernel vector Q.

If it is Q, this is exactly a precise mu-one instance at v, proving the desired transfer in this case. If it is zero, the new instance is zero mu. Its other B point support lies in the original H10, so its size h' is at most ten and is at least eight by the earlier zero-mu floor. Weight eight transfers to mu one, and weight nine is already excluded. It remains only to exclude h'=10.

## The ten-to-ten cycle is impossible

If h'=10, every original B_H(v)=1 and the new active set is exactly H. The original C=x contraction gives sum_H A_h tensor B_h=M_x. The new B=v contraction gives sum_H A_h tensor C_h=M_v. Every C_H(x)=1.

The full A_H span contains Ann(W_x) and has radical projection rank two, hence full rank six and span Ann(E). The original zero-mu weight-ten theorem gives rank(B_H|W_x)=4; the new zero-mu weight-ten theorem gives rank(C_H|W_v)=4.

On V_A times W_x_B times W_v_C only H remains: I vanishes through B_I, and all three C_G belong to D_E⊂Ann(W_v). These are precisely the hypotheses of the [standalone Cartan cross-code obstruction](../semisimple_Cartan_cross_kernel_obstruction_F2/README.md), now with ten terms rather than eleven. In fact the two four-dimensional codes would both lie in a kernel of dimension ten minus six equals four, so their intersection has dimension four. The actual anchored commuting-graph bound permits dimension at most two. Contradiction.

Thus the zero-mu alternative also transfers to mu one through weight eight, and the theorem follows. No self-cycle is counted as progress, and no target mu-one branch is presumed closed.

## Exact calibration and scope

The verifier checks all168 ordered actual Cartan pairs, the full D_E annihilator inclusions and Ann(E) ranks; all six possible paired I counts; and all42 rank-two maps from F2^3 onto F2^2. For each map it checks the unique three-column kernel and the complete new five-column kernel, retaining zero columns, repeated columns and three-column circuits. Full semantic necessity comes from the matrix span, alternation and code-intersection arguments above, not from controls alone.

Run `python -B proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point10_rank2_complete_transfer18/verify.py` after freezing. Independent review, Lean composition and production admission remain pending. The full tensor rank interval remains18–19.
