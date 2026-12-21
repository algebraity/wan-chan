# Every two-active-G weight-ten case transfers to mu one

In the precise zero-mu SEM13 branch with C(x)=10, if exactly two of the three G first factors are active on the Cartan kernel E, the same original summands yield a precise mu-one instance. The full C_G span may have dimension two or three. This generalizes the earlier rank-two-output statement. The untransferred weight-ten frontier therefore has all three G first factors active on E, and the separate full-rank-two-output transfer allows its C_G columns to be independent.

The target mu-one branch remains open. The theorem does not claim all weight ten or rank eighteen impossible. All transfers preserve original full factors and at most eighteen terms. The analytic SEM12/FLAG chain and the weighted Cartan lemmas are explicit dependencies.

## Original full factors and the Cartan pair

Use I5,H10,G3 as before. Exactly two G act on E at both other points, so paired actual rank floors give A(u)=4 and A(z)=5 after naming them. Let g0 be the third G slot, whose full A factor annihilates E. The two active full C_G columns are independent and span D_E, because they alone realize tau(E,W_x,V). They annihilate E and W_z. The third full C_g0 is arbitrary in Ann(x), retaining every lift.

Write C_I|W_x=P*c with c(x)=0. If c(u)=1, tightness at u puts P inside the three I slots active at z. Near A_z5 cannot have a C-zero orientation because some active C_i(z)=P_i is one. Its B-zero orientation has the exact outside kernel P and selected B-live thirteen, exactly as in the [earlier two-G proof](../semisimple_near5_thirteen_zero_mu_point10_rank2_two_G_transfer18/README.md). The inactive G slot never enters the new outside five, so its arbitrary C lift does not change this transfer. This is a precise mu-one target.

It remains to treat c(u)=0. Then all C_I and the two active C_G evaluate zero at u,z. Put delta=C_g0(u)=C_g0(z), since C_g0(x)=0. The ten H values give

`C(u)+C(z)=10+2*delta`.

Both actual ranks are four, so C(z)≤8.

## The B-zero near orientation transfers through weight eight

If the outside B factors at A_z5 annihilate W_z, SEM12 gives selected B-live thirteen. All other outside C point values at z are zero, so the new instance is zero mu with third C point at most eight. The prior lower-eight theorem leaves exactly eight, and the complete weight-eight theorem transfers it to precise mu one.

## The C-zero near orientation has only small or impossible targets

Suppose the outside C factors annihilate W_z. SEM12 gives selected C-live thirteen. Tightness at u puts both active G B factors in Ann(W_u), so their values at z are zero. Every B_I(z) also vanishes. The new outside other B word is therefore zero, giving a precise zero-mu instance with source A and selected C at z.

Its active third B set lies in H_eff=H10 union {g0}, so its size k is at most eleven and at least eight. Weight eight transfers to mu one; weight nine is already excluded. We now exclude k=10 and11 without discarding the g0 full cross contribution.

The original full A_H span is Ann(E), of dimension six. A_g0 also belongs to Ann(E), hence full A_H_eff has dimension six. Set r_h=C_h(x) and s_h=B_h(z) on H_eff. The vector r is one on H10 and zero at g0; s is the new active B word. Only H_eff contributes to the full slices C=x and B=z. Thus

`sum r_h A_h tensor B_h=M_x`, `sum s_h A_h tensor C_h=M_z`.

The **weighted** B evaluation code r*B_H_eff on W_x has rank four by the original zero-mu form. The weighted C code s*C_H_eff on W_z has rank four by the new zero-mu form at weight at least ten. On V_A times W_x_B times W_z_C, I disappears through B_I and the two active G disappear through their full C columns in D_E. Only H_eff remains.

If k=11, supports of r and s cover all eleven positions. If k=10 and g0 is active, the only missing s position is in H10, so the supports again cover every position. The [weighted covering-code theorem](../semisimple_Cartan_cross_kernel_weighted_obstruction_F2/README.md) gives a contradiction in each of these eleven support cases. Using unweighted H_eff codes here would be invalid; the weights in both matrix identities and code maps are essential.

The sole remaining case is k=10 with g0 inactive. Then s=r. On the original H10 alone, the unweighted full slice identities are M_x and M_z, both opposite radical codes have rank four, full A_H rank is six, and B_H(z)=C_H(x)=the all-one word. The full cross restriction equals these ten H terms plus the single ordinary g0 term. That residual has first-factor image contained in the line span(A_g0), of dimension at most one. The [small-residual Cartan theorem](../semisimple_Cartan_cross_kernel_weighted_obstruction_F2/README.md) requires actual graph-image dimension at least three and forbids a residual first image of dimension at most two. This is the contradiction for the twelfth support case.

Every C-zero alternative thus transfers through weight eight or contradicts an explicit predecessor. Together with the other orientation and c(u)=1, this proves the theorem.

## Verification and limits

The verifier pins the full actual Cartan, outside-kernel and SEM predecessors, checks all12 critical r/s support pairs (eleven covering and one residual), both delta paired-count bounds, and all70 nonzero outside-kernel markers from the direct actual geometry proof. The complete weighted and residual lemmas independently check all168 actual Cartan maps and GL3 quotient graphs. The present proof is their semantic composition; marker enumeration alone is not substituted for its full matrix identities.

No missing-weight argument infers equality of individual full A columns, no local rewrite is asserted to preserve the whole tensor, and no target is presumed excluded. Independent and fresh root replays pass. Lean composition and production admission remain pending. Run `python -B proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point10_two_G_complete_transfer18/verify.py` after freezing. The full tensor rank stays18–19.
